# Studio usability review, 2026-12-12

Review branch only: `review/studio-usability`. No release, tag or merge. Approved source `097f2faeb0fd8a188a5331b5519bc0934e813bfd` remains the rollback; main remains its generated bundle commit `6cf1d05932113c915f896a4f80019a1bd0fbb0c5`.

Tested candidate production source ends at `b45c9bbc95b3dd9a4a85afb3ebff931a2f810867` (including lazy-pack change c29d00a). The exact tested standalone bundle is [7cad766/dist/main.lua](https://github.com/h4chub/WindUI/blob/7cad766fed2444ef1403792653d77abb0bd1d1ee/dist/main.lua). Later review commits contain test/evidence/docs and generated build metadata, without further production changes.

## Result and remaining review

The candidate adds Studio-only opt-in keyboard search, window-state hooks through existing config custom data, and reduced motion. The existing controls and default motion stay intact. Slow custom banner resolvers are deferred/cancelled, native image assignment is nonblocking, and the original icon data loads per pack on demand.

The final standalone bundle passed 24 functional assertions. Six original icon packs passed lazy-allocation, generalized-iteration, native data-identity and resolver checks; custom pack registration also passed. The minimum-width search, minimize, fullscreen/revert and close/cancel hitboxes worked. Reopen/resize containment passed at rendered 559x350 (scale 0.6423076923, window 462.46x334) and 1278x720 (scale 1, window 720x520). The checks use experience-only official VirtualInput in an owned generated place, never Roblox Player or CoreGui input synthesis.

Physical Escape remains a human check: Studio permanently reserves that key from VirtualInput. Ctrl+F, typed queries and Enter were delivered through VirtualInput; cancellation uses the same handler called by the Escape listeners. That handler restored the prior tab/scroll and released search focus without activating the matched control. Standard Studio disables the upstream file backend, so persistence was tested through the existing profile API contract and JSON roundtrip, not real disk I/O. A supported host config backend still needs an end-to-end integration check. Full-frame-rate animation feel also needs human review.

## Real visual evidence

[Actual short Studio clip](studio-review.mp4), 15.96 seconds, 2064x1162. This is 149 sequential native Studio screenshot samples, approximately 9.30 samples/second, encoded with their elapsed intervals and no interpolation. It shows the search result/selection, cancellation, normal close/reopen, reduced motion and a drag. It has no audio. The requested recording app was not approved; this sampled native capture is not a full-frame-rate recording. A CaptureService probe omitted the library UI and was rejected as evidence. Original frame intervals are in [capture-timestamps.json](capture-timestamps.json).

![Approved and candidate Controls captures](default-parity.png)

Both captures use the same 720x520 Dark window, tabs, values, sample sky image, 80px image-only banner and viewport. New optional features are omitted for default parity. The 1164x840 settled window crop has **0 changed pixels out of 977,760**. PNG crops are byte-identical. This verifies the displayed Controls state, not every possible component state; source guards cover the unchanged modules. 58 upstream modules match exactly, with explicit reviewed exceptions for initialization, the approved layout and functional motion/search hooks. MIT and pinned icon data remain intact.

## Bundle size

| Build | Bytes | SHA-256 |
| --- | ---: | --- |
| Approved baseline | 1,321,454 | e3a1295ec73ed7ffd101c2868072c9a3be3e94be236069747b41a4de81abb772 |
| Tested candidate | 1,331,277 | 7223d31df9b688455b87ae3f1f1fd2fb3500140686bfa68644be8edd6e1b53da |

Increase: 9,823 bytes (0.74%). No new dependencies. The existing DarkLua/GitHub build remains in use. No claims about FPS or memory have been inferred from build logs.

## Startup method

Studio 0.750.0.7502041 on the user's Mac, native generated owned place, no character spawn. Identical Dark demo, 720x520 window, same controls and built-in sky image. The final gate uses HD 720, ActualResolution 1280x720, with a measured-viewport equality assertion after every case. Candidate keyboard search and RememberWindow are enabled; ReducedMotion is false. Baseline has its original API and motion. Banner is either absent or enabled with height 80 and Crop, with no external image request.

Five matched runs per banner state, baseline/candidate order reversed on alternating runs, one case per fresh Play client: 20 sessions total. A five-second startup/plugin settling wait is outside the clock. Timing starts before cloning/requiring the exact bundled ModuleScript and constructing the same demo. It ends inside the callback of a real toggle click. The test-only bounded click probe includes two pointer-settling frames and retries during the original moving opening window. This is measured first successful click under that probe, not a theoretical minimum interactive time. Construction time, attempts, viewport and Studio version are retained for every row.

Asset, engine bytecode and OS caches were not purged; these are fresh-client/library cold starts, not network-cold or fresh-process launches. Existing installed plugins remained in place, including a failed asset plugin and an Animation Spoofer server notice. Other desktop processes were not isolated. Treat small timing differences as observations from five runs, not universal speed guarantees.

| Median first successful click | Baseline ms | Candidate ms | Change ms |
| --- | ---: | ---: | ---: |
| Banner off | 783.845 | 749.736 | -34.109 |
| Banner on | 750.027 | 750.622 | +0.596 |

The banner-on median differs by +0.596 ms, below a single 60 Hz frame (16.67 ms). This is effectively unchanged in this small sample, not evidence of a speedup. The earlier substantial banner-on regression was resolved; the final fixed-viewport sample shows no frame-scale startup slowdown.

| Run | Baseline off ms | Candidate off ms | Baseline on ms | Candidate on ms |
| --- | ---: | ---: | ---: | ---: |
| 1 | 1134.157 | 733.830 | 749.725 | 733.331 |
| 2 | 783.845 | 783.979 | 919.234 | 750.622 |
| 3 | 822.550 | 733.781 | 780.775 | 750.063 |
| 4 | 733.140 | 881.311 | 737.557 | 766.388 |
| 5 | 750.110 | 749.736 | 750.027 | 750.659 |

[Raw final JSON](data/final-cold.json) / [CSV](data/final-cold.csv). All 20 measured viewports were exactly 1280x720.

Raw final JSON/CSV accompanies this report. Earlier exploratory datasets are retained, including the native-image-defer and pre-lazy banner regressions that prompted the fixes. The default lazy and first opt-in series used changing Studio layouts/viewport widths and are not the final matched gate. Read-only command-bar probes also occurred during the default exploratory series. No timings were discarded from the saved evidence to improve a result.

## Normal-motion responsiveness

Five baseline/candidate pairs using actual experience UI input; no reduced motion. Raw data is [data/responsiveness.json](data/responsiveness.json). Candidate optional Studio features are omitted in this normal-default comparison; the enabled reduced-motion/restore behavior is covered by the functional tests and clip.

| Median metric | Baseline ms | Candidate ms |
| --- | ---: | ---: |
| Minimize input to content hidden | 32.900 | 33.425 |
| Minimize input to root hidden | 448.551 | 449.459 |
| Open call to content visible | 67.346 | 66.749 |
| Open call to geometry equality | 650.979 | 650.989 |
| Drag input to first position change | 17.233 | 16.581 |

Every drag moved 40 pixels. Geometry equality may occur before Tween.Completed because of numeric rounding; it is not the complete animation duration. The observed close/open and drag response remains near the original frame-level behavior. No claim of perceptually faster motion is made.

## Files and reproduction

- [Opt-in API, configuration audit and constraints](../STUDIO-USABILITY.md)
- [Evidence metadata and hashes](evidence.json)
- [Functional output](data/functional.txt)
- [Owned Studio test harness instructions](../../../tests/studio/README.md)

All fixture scripts, input synthesis, clocks and test loops live under tests/studio and are excluded from the standalone library. Production additions have no polling loops, image-loading waits or repeating hidden effects. Existing upstream component behavior remains the baseline. Restore the device simulator to default after running the isolated test.
