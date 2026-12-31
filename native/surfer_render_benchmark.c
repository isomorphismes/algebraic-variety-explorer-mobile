/* Host-only observation of the public tiled session path. Build once with
 * linker counters and once without. No listener, VM, display or touch clock. */
#define _POSIX_C_SOURCE 200809L
#include "surfer_render_session.h"
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

enum { preview = 144, final = 384 };
static uint32_t pixels[final * final], expected[preview * preview];
static size_t publications;
static double ready_at;

static void check(bool ok, const char *reason)
{
    if (!ok) { fprintf(stderr, "FAIL render benchmark %s\n", reason); exit(1); }
}

static double milliseconds(clockid_t clock)
{
    struct timespec t;
    check(clock_gettime(clock, &t) == 0, "clock");
    return t.tv_sec * 1000.0 + t.tv_nsec * 1e-6;
}

#ifdef COUNT_ALLOCATIONS
/* These wrappers count only direct references in the executable. Calls
 * internal to libc, libm and pthreads are outside the measurement. */
static atomic_size_t allocations;
void *__real_malloc(size_t);
void *__real_calloc(size_t, size_t);
void *__real_realloc(void *, size_t);

void *__wrap_malloc(size_t bytes)
{
    atomic_fetch_add_explicit(&allocations, 1, memory_order_relaxed);
    return __real_malloc(bytes);
}
void *__wrap_calloc(size_t count, size_t bytes)
{
    atomic_fetch_add_explicit(&allocations, 1, memory_order_relaxed);
    return __real_calloc(count, bytes);
}
void *__wrap_realloc(void *prior, size_t bytes)
{
    atomic_fetch_add_explicit(&allocations, 1, memory_order_relaxed);
    return __real_realloc(prior, bytes);
}
#endif

static surfer_surface_handle surface_for(bool jacobian)
{
    /* Lexicographically ordered PreparedSurface and three derivatives. */
    const int32_t sphere_offsets[] = {0,4,5,6,7};
    const double sphere_coefficients[] = {-0.64,1,1,1,2,2,2};
    const int32_t sphere_xyz[] = {0,0,0, 0,0,2, 0,2,0, 2,0,0, 1,0,0, 0,1,0, 0,0,1};
    const int32_t offsets[] = {0,6,11,16,19};
    const double coefficients[] = {1,3,12,6,9,3, 3,12,12,18,9, 1,24,6,27,6, 3,6,3};
    const int32_t xyz[] = {
        0,1,0, 1,0,1, 1,2,0, 2,1,1, 2,3,0, 3,2,1,
        0,0,1, 0,2,0, 1,1,1, 1,3,0, 2,2,1,
        0,0,0, 1,1,0, 2,0,1, 2,2,0, 3,1,1,
        1,0,0, 2,1,0, 3,2,0
    };
    surfer_surface_handle handle;
    const surfer_status status = jacobian ?
        surfer_surface_create_copied(1,6,offsets,5,coefficients,19,xyz,57,&handle) :
        surfer_surface_create_copied(1,2,sphere_offsets,5,sphere_coefficients,7,sphere_xyz,21,&handle);
    check(status == SURFER_OK, "surface");
    return handle;
}

static surfer_status publish(void *state, uint32_t *image, size_t count)
{
    const size_t side = *(const size_t *)state;
    check(count == side * side, "publication size");
    memcpy(pixels, image, count * sizeof(*image));
    ready_at = milliseconds(CLOCK_MONOTONIC);
    publications++;
    return SURFER_OK;
}

typedef struct {
    surfer_render_session_handle session;
    surfer_render_epoch epoch;
    surfer_surface_handle surface;
    size_t processors;
} draw;

static surfer_status render(draw work, size_t side, double yaw,
    const surfer_render_worker_hooks *hooks)
{
    const surfer_scene scene = surfer_default_scene(NULL);
    const surfer_render_quality quality = {
        side == final ? SURFER_AA_QUINCUNX : SURFER_AA_OG_1X1, 0.3f
    };
    return surfer_render_session_render_tiled_publish_with_hooks(work.session, work.epoch,
        work.surface, &scene, work.processors, side, side, 2.15, yaw, -0.35, 1.0,
        quality, publish, &side, side * side, hooks);
}

static void frame(draw work, size_t side, double yaw, bool save)
{
    check(surfer_render_session_begin(work.session, &work.epoch) == SURFER_OK, "begin");
    publications = 0;
#ifdef COUNT_ALLOCATIONS
    allocations = 0;
#else
    const double cpu = milliseconds(CLOCK_PROCESS_CPUTIME_ID);
    const double start = milliseconds(CLOCK_MONOTONIC);
#endif
    check(render(work, side, yaw, NULL) == SURFER_OK && publications == 1, "frame");
#ifdef COUNT_ALLOCATIONS
    printf("calls\t%zu\t%zu\n", side, atomic_load(&allocations));
#else
    const double elapsed = milliseconds(CLOCK_MONOTONIC) - start;
    printf("frame_ms\t%zu\t%.6f\t%.6f\n", side, elapsed, milliseconds(CLOCK_PROCESS_CPUTIME_ID) - cpu);
#endif
    if (save) {
        const size_t count = side * side;
        FILE *file = fopen(side == final ? "final.argb" : "preview.argb", "wb");
        check(file && fwrite(pixels, sizeof(*pixels), count, file) == count &&
            fclose(file) == 0, "save pixels");
    }
}

#ifndef COUNT_ALLOCATIONS
static atomic_bool started;

static surfer_status signal_worker(void *state, void **token)
{
    (void)state;
    *token = NULL;
    started = true;
    return SURFER_OK;
}

static surfer_status end_worker(void *state, void *token)
{
    (void)state;
    (void)token;
    return SURFER_OK;
}

static void *old_frame(void *opaque)
{
    const surfer_render_worker_hooks hooks = {signal_worker, end_worker, NULL};
    check(render(*(draw *)opaque, final, 0.55, &hooks) == SURFER_CANCELLED,
        "old frame must still be running at supersession");
    return NULL;
}

static void drag(draw work)
{
    check(surfer_render_session_begin(work.session, &work.epoch) == SURFER_OK, "old epoch");
    draw prior = work;
    started = false;
    publications = 0;
    pthread_t thread;
    check(pthread_create(&thread, NULL, old_frame, &prior) == 0, "launch");
    const struct timespec poll = {0, 50000}, delay = {0, 2000000};
    while (!started) check(nanosleep(&poll, NULL) == 0, "worker wait");
    check(nanosleep(&delay, NULL) == 0, "supersession delay");
    const double cpu = milliseconds(CLOCK_PROCESS_CPUTIME_ID);
    const double input = milliseconds(CLOCK_MONOTONIC);
    check(surfer_render_session_begin(work.session, &work.epoch) == SURFER_OK, "move epoch");
    check(pthread_join(thread, NULL) == 0 && publications == 0, "obsolete publication");
    const double drained = milliseconds(CLOCK_MONOTONIC);
    check(render(work, preview, 0.71, NULL) == SURFER_OK && publications == 1 &&
        memcmp(pixels, expected, sizeof(expected)) == 0, "replacement preview");
    printf("drag_ms\t%.6f\t%.6f\t%.6f\n", drained - input, ready_at - input,
        milliseconds(CLOCK_PROCESS_CPUTIME_ID) - cpu);
}
#endif

int main(int argc, char **argv)
{
    check(argc == 4 && (!strcmp(argv[1], "sphere") || !strcmp(argv[1], "jacobian")),
        "usage: benchmark sphere|jacobian processors repetitions");
    draw work = {.processors = strtoul(argv[2], NULL, 10)};
    const size_t repeats = strtoul(argv[3], NULL, 10);
    check(work.processors > 0 && work.processors <= 32 && repeats > 0 && repeats <= 1000, "range");
    work.surface = surface_for(!strcmp(argv[1], "jacobian"));
    check(surfer_render_session_create_for_processors(work.processors, &work.session) == SURFER_OK,
        "session");
    for (size_t i = 0; i < repeats; i++) {
        frame(work, preview, 0.71, i == 0);
        memcpy(expected, pixels, sizeof(expected));
        frame(work, final, 0.55, i == 0);
#ifndef COUNT_ALLOCATIONS
        drag(work);
#endif
    }
    check(surfer_render_session_release(work.session) == SURFER_OK &&
        surfer_surface_release(work.surface) == SURFER_OK, "release");
    return 0;
}
