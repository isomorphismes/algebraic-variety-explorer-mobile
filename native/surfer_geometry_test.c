/* Exercise the private production routines without adding exported test hooks.
 * Compile this translation unit separately from the ordinary public API tests. */
#include "surfer_raytracer.c"
#include <stdio.h>

static int close_to(double actual, double expected, const char *name)
{
    if (isfinite(actual) && fabs(actual - expected) <= 1e-14) {
        return 1;
    }
    fprintf(stderr, "FAIL: %s actual=%.17g expected=%.17g\n", name, actual, expected);
    return 0;
}

int main(void)
{
    const surfer_vec3 unit = normalize_vector((surfer_vec3){3.0, 4.0, 0.0});
    const double norm = sqrt(unit.x * unit.x + unit.y * unit.y + unit.z * unit.z);
    const orthographic_view full = make_orthographic_view(80, 40, 2.15, 0.0, 0.0, 1.0);
    const orthographic_view zoom = make_orthographic_view(80, 40, 2.15, 0.0, 0.0, 2.0);
    if (!close_to(unit.x, 0.6, "unit x") ||
        !close_to(unit.y, 0.8, "unit y") ||
        !close_to(unit.z, 0.0, "unit z") ||
        !close_to(norm, 1.0, "unit length") ||
        !close_to(full.half_v, 1.075, "full height radius") ||
        !close_to(full.half_u, 2.15, "full width radius") ||
        !close_to(zoom.half_v, 0.5375, "zoom height radius") ||
        !close_to(zoom.half_u, 1.075, "zoom width radius")) {
        return 1;
    }
    puts("SURFER nonunit vector and rectangular camera: PASS");
    return 0;
}
