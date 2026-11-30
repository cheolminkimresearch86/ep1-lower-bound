# Native verification of the EP1 lower bound

## V3 protected source trial

The trial completed on 2026-11-29 KST on x86-64 Linux. It started with an empty project build directory. A restored, pinned public Lean 4.36.0 distribution (commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and the official mathlib cache (mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`) supplied the external dependencies. Cache acquisition had already completed. The run independently compiled the canonical Challenge with only the public dependencies, built Solution and its 80 supporting modules, and used protected exports in separate judge processes. Project source files and proof inputs were mounted read-only for the checks.

| Trial input or check | Observed result |
| --- | --- |
| Trial 2 source ZIP SHA-256 | `43d483a92d996355524cc037511e3c6d4d757f1125af18e64c67ed10ddd6dad3` |
| V3 W10GridOrder.lean SHA-256 | `819ab268782319deb7c7b13ce90354f9631e0ac39bb0e34d90bc6a5eee86abe1` |
| Canonical Challenge export | 173,743,549 bytes, SHA-256 `2658d3063d08103bd1383ba6ef60b9f8c7904181aa206156bc5ee70a2a11a9df` |
| Complete Solution export | 420,538,180 bytes, SHA-256 `ac8c501ca6e80177adc2a949e0d740a020d7b9881ef98e178fde56a37c256645` |
| Native Comparator | Exit 0 in 306.777 s. All six contracts passed against the canonical Challenge under the original permitted axioms. Both NanoDa and the default Lean kernel accepted the Solution. |
| Additional con-ron | Exit 0 in 176.537 s. Accepted 55,983 declarations from the same complete Solution with `--jobs=2 --verified` and stock fuel. |
| Proof bodies, types and axioms | A fresh Lean inventory of 713 safe declarations matched the six contract types and four specified definition bodies with V2. The elaborated type of `W10GridSound.margin_real` matched V2. The inventory traced local proof-body paths from both endpoint theorems and found only permitted axioms. |
| Controls | A matching core fixture passed. The native Comparator rejected a changed numeral and a separate forbidden axiom in core-only fixtures. It also rejected the actual EP1 Solution against an independently exported Challenge whose homogeneous numerator had been increased by one. |

The first local patch passed the mandatory Comparator checks. Its con-ron run exited 3 in 87.578 s after exhausting fuel in `whnfCore` at `W10GridSound.margin_integer_components`, fold position 55550. The second patch uses the certificate's defining equation to recover its original decision instance.

Only the local proof in W10GridOrder.lean and its newly factored helpers differ from the V2 Lean sources. The Challenge, Solution, six target names, mathematical data, allowed axioms and public dependency lock retain their V2 bytes. The public protected command blocks are the V2 recipe. The local harness attached the pre-restored public dependencies and used separate bubblewrap processes for those stages. The timings refer to the two checker processes running concurrently on this host. The source-trial ZIP in the table predates the documentation update. Its digest identifies the input to that trial. Use the separate archive receipt to identify the exact distribution ZIP and the outcome of its clean replay. Keeping that receipt outside the ZIP avoids a self-referential hash.

License and attribution terms are recorded in [LICENSE](LICENSE) and [NOTICE](NOTICE). The checks concern the EP1 lower bound. Independent human review, an outside reproduction and registry validation remain open.

## Historical V2 verification

The following measurements, export hashes, port corrections and sandbox observations belong to V2 on 28 November 2026 KST.

The frozen Work 12 EP1 archive was 126,090 bytes, SHA-256 `4c77d26d2cc60e4dae45d7d6fb25a9d74f4df7dffadbbe645ef8fb45b9f20cbb`. Its 80 supporting files came from the historical lower path plus the raw Fourier and zero-value endpoint modules. This successor preserves that original archive and the earlier RC1 full verification separately.

The same Linux host compiled the new port with Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` and mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The 80 local supporting modules, Challenge and Solution all elaborated. Only public upstream dependencies and their pinned official cache were used as external inputs. The two statement files and comparator.json have the same bytes as the frozen candidate. The two intentional theorem holes occur only in Challenge. The four exposed helper specifications and the two result statements remain the six comparator targets.

| Changed proof source | Port correction |
| --- | --- |
| W10DualPeriodization.lean | Imports Mathlib.Analysis.PSeries explicitly. |
| W10EPApprox.lean | Imports Mathlib.MeasureTheory.Group.Integral and Mathlib.MeasureTheory.Measure.Haar.Unique explicitly for the group integral and Haar instance. |
| W10DualRoundedIteration.lean | Exposes the existing nextZ definition used in exported theorems. Its defining expression is unchanged. |
| W10DualCellUnfold.lean | Gives the restricted continuous map explicitly in the norm inequality because the placeholder did not elaborate. |

The native checks on 28 November 2026 had the following scope.

| Test | Observed result |
| --- | --- |
| Clean source build | 82 successful module elaborations from an empty project build directory. The sum of per-module command times was 371.844 s. The 82 primary .olean files matched a separate build of the corrected sources on the same host. Auxiliary .olean segments are not part of this byte-equality claim. |
| Independent specification compilation | Challenge.lean was compiled under a fresh module name with only the pinned public dependencies on its search path. The protected specification export was 173,743,549 bytes, SHA-256 `2658d3063d08103bd1383ba6ef60b9f8c7904181aa206156bc5ee70a2a11a9df`. |
| Solution export | 420,555,462 bytes, SHA-256 `7ee9275f664755bbe6d5dd6247adbbdac5924767fe74c22da619b81ede2a4584`. The clean build reproduced the same export bytes given to the mandatory native judge. |
| Declaration comparison and permitted axioms | Lean 4.36's `lake comparator` consumed the protected Challenge and Solution exports. It accepted all six named statements and their axiom closures under propext, Classical.choice and Quot.sound. Local zero-trust inventories compared the four helper definition bodies, checked the six theorem types, and identified 19 proof-body paths. There are 713 safe declarations in the local Solution closure's inventory. |
| Mandatory independent kernel and Lean kernel | The registered NanoDa kernel and default Lean kernel both accepted the actual Solution. The Comparator printed its success marker and exited 0. |
| Additional con-ron | On the same Solution export, con-ron --jobs=2 --verified exited 3 after 87.710 s. The pinned registry classifier labels this `declined / fuel-exhausted`. Its diagnostic names whnfCore in W10GridSound.margin_real at fold position 55562. The decline is a separate result from the accepted mandatory checks. |
| Semantic controls | One matching core-only pair passed all three kernels. The actual Comparator rejected a changed numeral and a forbidden axiom in separate core-only controls, and rejected an independently compiled EP1 specification that increased the numerator in the homogeneous theorem from 13200964896831 to 13200964896832. |
| Isolation and independence | The unchanged stock sandbox could not initialize loopback on this host. The local run used a real bubblewrap filesystem sandbox and a fresh private network namespace with no external routes and no effective capabilities, with only selected local public dependencies and proof inputs exposed. No registry server or independent human operator took part. |

The original control runner failed before comparison because Lean 4.36 requires even core-only fixtures to have a Lake manifest. The successor creates one by invoking Lake update inside each temporary fixture. The matching fixture passed all three configured kernels. The numeral-change fixture and the added-axiom fixture each returned exit 1 with the corresponding semantic diagnostic. These are independent, miniature controls. The stock README command on the primed clean build exited 1 in 0.416 s while bubblewrap tried to create /root on a read-only filesystem. A separate core fixture reached a loopback NETLINK_ROUTE permission error before judging. The native checks used local network-namespace isolation as specified above. The portable repository runner uses the ordinary `lake comparator` contract and requires a host where the necessary sandbox is available.

The author has not submitted this package to the registry. Reproduction by an outside operator on a separate machine and independent human peer review remain open. No registration number, public repository URL or release DOI has been assigned here.

## Historical compatibility notes on the other paper results

The paragraphs below describe the earlier V3-era compatibility assessment. Subsequent Work 13 A/B local three-kernel checks passed on their own frozen candidates; those results are distinct from this EP1-lower package and are not represented by its Comparator targets. Their publication-format and CGL redistribution questions remain separate.

The strict EP1 upper bound requires a witness generated from the official CGL ancillary file. The parent full verification reproduced 48 generated Lean modules from the file with SHA-256 `a268555389798aa132a46d90057f2dfa28bc1dcf81d212282b057349d2cbd9e9`. Redistribution of the third-party raw and derived data would require separate rights clearance or another policy-compatible input arrangement. The registry sandbox cannot be assumed to fetch these data during verification. A separate candidate would need to demonstrate this path against the current submission policy and independent kernels.

A full Dirichlet result would also need an independent, minimal Challenge defining the family, componentwise GRH, real-height limit inferior, and the numerator and denominator for the same fixed strip. The import closure would include 343 parent modules in a 533-module full reconstruction. Public trust of dependencies for a Challenge, the separate compilation and kernel-resource budget, and upstream source notices would all need to be checked for that candidate. Historical full-package replay records the Lean kernel result for RC1 and gives no NanoDa or Palomar result for the wider scope.

## Policy snapshot

Reviewed on 2026-11-28 KST. The published toolchain floor was v4.35.0-rc2. Lean v4.36.0 was eligible. The official mathlib v4.36.0 tag resolved to the pinned commit; the package lock transcribes that public manifest and its eight transitive dependencies. The project includes its substantive proof sources. At submission time, the owner must separately confirm authorization, provide the actual public repository and reviewed commit, and review the statements about responsibility and human understanding.

- [Palomar submission instructions](https://palomar-registry.org/how-to-submit)
- [PalomarSubmission policy checker, 952cc3697b3f335c6cc0c21932e55ee92921dd35](https://github.com/PalomarRegistry/PalomarSubmission/tree/952cc3697b3f335c6cc0c21932e55ee92921dd35)
- [PalomarPolicy, 5bd35cddcfc940532bb5f55e399d68b49b0986a5](https://github.com/PalomarRegistry/PalomarPolicy/tree/5bd35cddcfc940532bb5f55e399d68b49b0986a5)
- [PalomarTemplate, 2891de4c48955af824969a263d31b25e7a9a1406](https://github.com/PalomarRegistry/PalomarTemplate/tree/2891de4c48955af824969a263d31b25e7a9a1406)
