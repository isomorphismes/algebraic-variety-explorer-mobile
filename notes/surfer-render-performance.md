# What changes during a drag?

On this x86-64 host, the middle Jacobian's final frame went from 1,632,668 allocation calls to 39,358. Median time from superseding an active final render to copying a complete replacement preview fell by 0.62 ms. The distribution overlaps substantially. The measurements leave the cause of the C67 delay open.

## Two places that spend time

In [the Activity](../c-lua/idric/AVEInteraction.idric), DOWN records coordinates. A one-finger MOVE changes the camera. A preview can be admitted once 70 ms have elapsed since the last notification, including a final notification. The longest dimension is 144 pixels during interaction and 384 on release. These rules are unchanged.

[The controller](../c-lua/idric/AVERenderController.idric) starts a new epoch on admission. One pending request can replace another. An active worker can finish parsing, expanding and copying a formula that has already become obsolete. [The bitmap path](../c-lua/idric/RequestedBitmap.idric) checks again before allocating pixels and after native rendering. The UI checks once more before accepting the bitmap. A long enough preview could be repeatedly superseded during a sustained drag.

Native workers already poll for cancellation. One race remained between borrowing the surface and setting up the frame. Forcing a new epoch at that point used to allocate five buffers and start four workers. [The new check](../native/surfer_render_session.c) skips all five and all four. The [regression](../native/surfer_original_workers_test.c) also checks that the old frame never publishes, the replacement succeeds and owners are released. Invalidation after this check still relies on cooperative cancellation. The race test establishes the cost when triggered. Its frequency on a phone is unknown.

## Measurement

The [host probe](../native/surfer_render_benchmark.c) uses the public tiled render session, a copied surface, eight reported processors and four actual rendering workers. The camera uses height 2.15, pitch −0.35 and zoom 1. The 384² final uses yaw 0.55 and adaptive quincunx at 0.3f. The 144² preview uses yaw 0.71 and one sample per pixel. The drag trial advances the epoch 2 ms after observing the first worker start on a separate final render. It waits for that obsolete render to return, then renders the changed view and checks the result against an uninterrupted preview. The old publisher must never run.

**Move to preview** includes epoch admission, waiting for the old render to stop and join, rendering and copying the complete replacement ARGB array. **Drain** ends before starting the replacement. Independent preview and final times cover the ordinary synchronous render calls. This host has no C67 display. Timing excludes gesture admission, Idriç preparation, VM attachment, JNI transfer, bitmap creation, UI scheduling and presentation. A physical comparison would need the input event timestamp and first presented frame carrying that newer view, with the same scene and gesture on each build.

The [measurements](surfer-render-times.tsv) contain eight interleaved blocks on a shared Debian 13 x86-64 host (Xeon Platinum 8573C). Each scene and stage has five repetitions per block. Sample 0 warms up the process. The table gives medians of the remaining 32 observations in milliseconds, with nearest-rank p90 for move to preview. The last two columns sum process CPU time across threads. Stage order rotates through the four offsets of base, roots, candidate, columns. Scene order alternates between blocks. An earlier run without CPU clocks encountered multi-second host stalls. Its final medians for the baseline and candidate were 149.3 and 129.8 ms on the Jacobian and 69.5 and 82.2 ms on the sphere. Timing varies with load.

| Scene | Stage | Preview calls | Final calls | Preview | Final | Drain | Move to preview | p90 | Preview CPU | Final CPU |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Jacobian | base | 234,368 | 1,632,668 | 14.91 | 98.02 | 0.36 | 15.36 | 19.01 | 44.60 | 294.93 |
| Jacobian | roots | 97,840 | 612,272 | 14.85 | 98.56 | 0.39 | 15.61 | 32.61 | 44.16 | 298.55 |
| Jacobian | columns | 15,734 | 39,358 | 14.10 | 91.08 | 0.33 | 15.63 | 23.43 | 40.39 | 279.46 |
| Jacobian | candidate | 15,734 | 39,358 | 14.38 | 91.81 | 0.31 | 14.75 | 21.55 | 42.20 | 281.97 |
| Sphere | base | 215,706 | 1,483,412 | 7.81 | 51.11 | 0.32 | 8.41 | 14.42 | 21.93 | 159.53 |
| Sphere | roots | 99,334 | 652,598 | 6.81 | 47.14 | 0.28 | 7.73 | 9.50 | 19.50 | 143.40 |
| Sphere | columns | 12,014 | 32,310 | 6.41 | 42.34 | 0.34 | 7.25 | 12.74 | 17.65 | 132.25 |
| Sphere | candidate | 12,014 | 32,310 | 6.33 | 42.36 | 0.35 | 7.12 | 13.04 | 18.73 | 129.68 |

- **base** uses [d289976](https://github.com/isomorphismes/algebraic-variety-explorer-mobile/commit/d289976beeb6a83d2a04f0f6bade9c2ad9340d37).
- **roots** is an isolated diagnostic build with scratch attached only around the call to `first_root_for_surface_family` in the row-based trace. Column evaluation still uses the original heap. This isolates the first change without adding a run-time switch to the app.
- **columns** is [the complete scratch change](https://github.com/isomorphismes/algebraic-variety-explorer-mobile/commit/b25d1f7ab49edff5d52e9427af031b8135ed2fae). It extends reuse to Y powers and dense coefficients for surface and gradient columns.
- **candidate** adds [the early epoch check](https://github.com/isomorphismes/algebraic-variety-explorer-mobile/commit/827b28833d324d20924adc03f838aee02c55c2f7). The ordinary drag trial supersedes work after startup. Only the deterministic race test isolates this check's benefit.

## What the allocator did

In the baseline Jacobian final, 1,020,396 calls came from root finding. Reflection and scaling used 280,523, reverse-shift sign changes 186,913, candidate stack storage 173,382, shrink and initial copies 346,764, half stretches 9,522, child copies 19,044, shifts 4,247 and deflation one. Column powers and dense outputs had 286,457 calls each. The remaining 39,358 comprise 21,632 XYZ/row arrays, 16,472 row power tables, 1,224 sort buffers, 24 corner grids, one surface borrow and five frame/worker buffers.

Each tile owns 16 slots of 16 doubles and an initial stack for 16 candidate intervals, about 2.8 KiB on this host. Every active polynomial owns a distinct slot. Zero-initialized requests clear reused storage. Larger or simultaneous demands spill to the existing checked allocator. A growing candidate stack copies live entries before moving to heap storage. There is no new degree limit, shared cache or cross-frame lifetime. Binary64 roots, binary32 colors, tolerances, traversal, AA and tile composition retain their operation order.

Allocation counts come from a separate link with wrappers on malloc, calloc and realloc. They cover direct references from the executable, including worker setup. Session creation, epoch admission and initial surface copying are outside those counts. Requested bytes are cumulative traffic. A separate diagnostic timed allocator calls and frees per thread over twelve interleaved trials. Each interval subtracts the adjacent empty clock interval. The capped estimate limits both intervals to 2 µs before subtraction to reduce descheduling effects and also loses genuine long calls. These sums overlap across workers and cannot be subtracted from elapsed frame time.

| Jacobian stage | Preview bytes | Final bytes | Preview allocator ms, capped | Final allocator ms, capped | Final allocator ms, uncapped |
|---|---:|---:|---:|---:|---:|
| base | 30,439,008 | 205,460,660 | 3.04 | 19.29 | 25.64 |
| roots | 9,235,296 | 47,063,420 | 1.33 | 7.09 | 8.69 |
| columns | 4,468,104 | 13,744,156 | 0.30 | 0.66 | 1.00 |
| candidate | 4,468,104 | 13,744,156 | 0.34 | 0.70 | 1.09 |

## Reproduction and image checks

Use [benchmark.grease](../examples/autogenerated/original-workers/benchmark.grease) with absolute paths to this checkout, the variant's native directory, qualified host ICK, its existing original-workers evidence directory and a fresh output. The driver verifies the compiler and cc1 digests and builds with strict floating point. This run used ICK fbe86e23d55cfec2000c08e61deea2a407fd7175 and [retained compiler and reference evidence](https://github.com/isomorphismes/algebraic-variety-explorer-mobile/actions/runs/52753293872). Run the emitted timed binary in separate writable directories with arguments `jacobian 8 5` or `sphere 8 5` for each block. It records side, elapsed and process CPU milliseconds for frames, and drain, move to preview and process CPU through return for drags. The first preview and final of each invocation are saved as raw host ARGB. The count binary is separate. The optional allocator clock experiment above used temporary wrappers.

Full arrays matched byte for byte between variants and between counted and timed runs. The Jacobian final SHA-256 was `54501078f2455438672d002e716bbcc648031c769b358f0a948e2ea29aebaf92`. The sphere final was `ff52d7c5cfc24200830a89d97bfeb0eddb7a9716655af65108f597ad42841c56`. Eight additional 384² released views covering both scenes at yaw 0.71, 0, −0.18 and 1.12 also matched byte for byte. The original numerical and worker suites remain the independent reference checks.
