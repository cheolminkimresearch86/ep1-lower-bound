# Three-kernel verification record — Selected Pair Energy

Author: Cheolmin Kim  
Record published: 2026-11-30 (KST)  
Manuscript: *Selected Pair Energy and Simple Critical-Line Zeros of Finite Linear Combinations of Dirichlet L-Functions*, v0.2.4.

**Status: author-reported, local frozen-source machine verification.** This supplementary record concerns three separately frozen proof candidates checked on 2026-11-29 KST. It is not a Palomar certificate, a new checker execution, an independent operator's reproduction, a human referee report, or a priority certification. Only the V3 lower-bound proof source is public in this repository. A and B are separate candidates whose release is on hold. No A/B proof source, CGL input, derived CGL module, private evidence archive, or private link is distributed by this document.

The original EP1 lower-bound submission commit is [b8fc22f48081bdc0f6ae2c0e6ac9f29c9fabaa4f](https://github.com/cheolminkimresearch86/ep1-lower-bound/tree/b8fc22f48081bdc0f6ae2c0e6ac9f29c9fabaa4f). This supplementary evidence branch is not a replacement submission. The author submitted V3 to Palomar on 2026-11-30; no registry verdict is asserted here.

## 1. Mathematical scope

For the full Carneiro–Milinovich–Ramos EP1 class of continuous, even, nonnegative, integrable real functions with Fourier transform nonpositive on |u| ≥ 1, let C(h) be the Fourier transform at zero plus its |u|-weighted integral over [-1,1]. Let C₁ be the infimum of C(h)/h(0) over this class with h(0)>0.

- **V3 (unconditional lower bound):** C(h) ≥ 1.3200964896831 h(0), including h(0)=0. The normalized ratio set is nonempty and bounded below, and C₁ ≥ 1.3200964896831.
- **A (unconditional strict upper bound):** C₁ < 6604/5000 = 1.3208, with an admissible normalized Schwartz witness originating from the CGL construction. Credit for the CGL/CMR upper-bound approach and witness is retained; the formal certification is not a claim of a new upper-bound method.
- **B (conditional strict simple-zero bound):** For each fixed admissible finite linear combination F of distinct primitive nonprincipal Dirichlet L-functions of the same modulus and parity, with the required nonzero real coefficients and root-number phases, assume GRH for each component. In any fixed valid strip containing all sufficiently high zeros of F and with 1/2 in its interior, the limit inferior as real height tends to infinity of the number of distinct simple critical-line zeros of F divided by the number of zeros of that same F in the strip, counted with multiplicity, is strictly greater than 6792/10000. The counts use 0 < Im(z) ≤ H. No zero-spacing assumption is made. The auxiliary existence statements for admissible families are unconditional. The external GRH proof has not been integrated into this formal candidate; B remains conditional.

The A/B summaries are not substitutes for the precise formal statements or the unavailable A/B source. The general EP1 formulation and dual methods have predecessors. Historical priority remains open.

## 2. Frozen clean-source replay

The original trials compiled the independent Challenge against pinned public dependencies and built the corresponding Solution from an empty project build directory. Protected exports were checked by the native Lean Comparator, NanoDa and the default Lean kernel. The same Solution export was also replayed by con-ron with `--jobs=2 --verified` and its default fuel. All three checkers operated on the corresponding identical export bytes within each candidate, not on a common export across the three candidates.

The pinned toolchain was Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and mathlib (`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`). The local protected replay used restored public dependency caches and isolated processes. It did not use a Palomar server. The permitted axiom closure was `propext`, `Classical.choice`, `Quot.sound`. Componentwise GRH in B is an explicit theorem hypothesis, not an extra global axiom.

| Frozen replay, 2026-11-29 KST | V3 lower | A upper | B simple zeros |
| --- | ---: | ---: | ---: |
| Comparator contracts (including specification contracts) | 6 | 8 | 10 |
| Rebuilt source modules, including Challenge where counted | 82 | 84 | 413 |
| Lean default kernel | PASS | PASS | PASS |
| NanoDa | PASS | PASS | PASS |
| con-ron verified profile | PASS | PASS | PASS |
| con-ron accepted declarations (includes dependencies) | 55,983 | 54,234 | 78,624 |
| Comparator + mandatory kernels, exit code | 0 | 0 | 0 |
| Comparator + mandatory kernels, seconds | 307.653 | 1842.250 | 1573.012 |
| Additional con-ron, exit code | 0 | 0 | 0 |
| Additional con-ron, seconds | 184.581 | 454.198 | 492.321 |
| Whole frozen replay wall time, seconds | 405.412 | 3143.173 | 4018.325 |

V3's final checker profiles ran concurrently; the profile times must not be added to estimate elapsed time. Declaration counts include library declarations and do not represent the number of new theorems. A/B rebuilt object files matched their respective first accepted trials (88/88 and 557/557); each candidate's Challenge and Solution exports matched its respective first accepted export.

## 3. Selected verbatim success markers from the archived logs

The following are **excerpts**, not complete logs. They were selected from the actual frozen replay logs; the SHA-256 values below identify the full original logs, not these excerpts. The raw private archives are retained, not published here.

### V3

```text
nanoda kernel accepts the solution
Lean default kernel accepts the solution
Your solution is okay!
con-ron: accepted 55983 declarations (--verified)
```

### A

```text
nanoda kernel accepts the solution
Lean default kernel accepts the solution
Your solution is okay!
con-ron: accepted 54234 declarations (--verified)
```

### B

```text
nanoda kernel accepts the solution
Lean default kernel accepts the solution
Your solution is okay!
con-ron: accepted 78624 declarations (--verified)
```

## 4. Artifact identity (SHA-256)

All hashes are for the historical artifacts, not newly manufactured exports. The archived V3 evidence ZIP and Work 13 aggregate evidence ZIP were retrieved again and their hashes checked on 2026-11-30; ZIP CRC checks succeeded. The nested A/B frozen source and result hashes, and all six full checker log hashes, were compared with their recorded receipts.

| Artifact | SHA-256 |
| --- | --- |
| V3 frozen source ZIP (99 entries) | `2992405a916faac41e911637272ed81f6cccd5f7704dc6e8fa1aa3387fa48dff` |
| V3 Challenge export (173,743,549 bytes) | `2658d3063d08103bd1383ba6ef60b9f8c7904181aa206156bc5ee70a2a11a9df` |
| V3 Solution export (420,538,180 bytes) | `ac8c501ca6e80177adc2a949e0d740a020d7b9881ef98e178fde56a37c256645` |
| V3 original mandatory log | `487166d241a239846ef7be0afea09a01ca0705865b6eec40b25e321c1911f345` |
| V3 original con-ron log | `5c0b29fcce232af60043660638744ccd70f45eb873a21d05362c4b43f0fbf8bc` |
| V3 result receipt | `64160feed86950ea6feb6ec0b0ff14a0027c55f4883468cd94e2470e9e0b68f5` |
| V3 publication source ZIP (100 entries) | `b834124f9a1aa0773c4ef2e3549119bfe8fabde0040d9c665aa07001db29b292` |
| A frozen source ZIP | `5cc3e4615cd0bcb5be693424b74f41aa27fb2e1378da659cfd38fad52fd02ec0` |
| A Challenge export (178,012,567 bytes) | `0d795535a69ace1df4730c7b11b7e701e152ff637dc2e8927ee6a4a0de7b6862` |
| A Solution export (400,897,760 bytes) | `bf28be7035f1456a88bac81515f1793af32bc841530967f7e95aa5ef8270032a` |
| A original mandatory log | `9b39006161fec8caef14ab670d9ded0463144ecf5efebae3841ad4d6d77f81c6` |
| A original con-ron log | `8958eaabb207fd960a71a44a64e203c6d38788cd98be06b2d17f84bca6cdcbb7` |
| A frozen replay result | `5216b76223f7e513f4c7088e16a0c50375ac3bc20e1390b43b9611e810a5c6fd` |
| B frozen source ZIP | `18e4b00b81357d82102cafb72cbcc3b9b8f864263284da2b3d2ec4c3da2e4710` |
| B Challenge export (358,415,344 bytes) | `8f8ab94d65d2f448e541de79a0f30a8085ccd5d67d2aed513b834566bcac0c74` |
| B Solution export (675,980,030 bytes) | `168b912489afaea922dcbc07c385ea497e9c3da09fa1528879348e537b0857aa` |
| B original mandatory log | `367cfc153571e7222c64de86bae6ecdad3d240829884dfccbbb89bb3793c137a` |
| B original con-ron log | `d09f4828bf55d304319f71a5f071d9b6ace72c65863993a6b2045c3cc61a6d50` |
| B frozen replay result | `9846699ee6c8165ddd14079254d7ec471d9f0d8e9f95dfc496799cab0730c343` |
| Private V3 evidence ZIP (not distributed) | `bfb68548c249c17144b6d5f46dfa98e9061923a3f552caf246d39ae003584edc` |
| Private Work 13 aggregate evidence ZIP (not distributed) | `328e012995d192944534b9768c3a312688db312035ffb505659ae7d16660a841` |

The publication receipt for V3 records a full remote tree and blob/mode comparison of 100 files. The original frozen source and that publication receipt agree on the SHA-256 hashes of all 82 Lean files and ten configuration/script/tool files. The difference in ZIP hashes reflects documentation, metadata and manifest changes, including the new rights note. The original frozen replay is **not** a new replay of the publication ZIP.

## 5. Negative controls and retained failures

- V3: the prior V2 and first V3 patch exhausted con-ron reduction fuel. The final V3 proof repair succeeded without increasing fuel. The actual V3 Solution was rejected against a Challenge with the homogeneous numerator increased by one; separate core-only fixtures rejected an altered number and a forbidden axiom.
- A: earlier comparison rejected a difference in helper-definition unfolding priority. After the compatibility repair, changed upper-bound numeral, changed strictness, and added forbidden axiom were rejected; the restored original passed.
- B: earlier comparison rejected a difference in an elaborated complex normed-space instance. After the compatibility repair, the comparator rejected changes to the bound, strictness, componentwise GRH hypothesis, numerator zero order, denominator multiplicity, and a forbidden axiom; the restored original passed.

These controls were separate validation trials, not an assertion that every possible wrong statement or proof is detected by the controls.

## 6. Reproduction and open obligations

The public V3 source and instructions are available at the pinned [README](https://github.com/cheolminkimresearch86/ep1-lower-bound/blob/b8fc22f48081bdc0f6ae2c0e6ac9f29c9fabaa4f/README.md), [VALIDATION](https://github.com/cheolminkimresearch86/ep1-lower-bound/blob/b8fc22f48081bdc0f6ae2c0e6ac9f29c9fabaa4f/VALIDATION.md) and [PROTECTED-REPLAY](https://github.com/cheolminkimresearch86/ep1-lower-bound/blob/b8fc22f48081bdc0f6ae2c0e6ac9f29c9fabaa4f/PROTECTED-REPLAY.md). The stock sandbox recipe requires a suitable host; the historical replay used a local protected adapter. A third-party replay of the publication commit and official registry acceptance are not claimed.

A and B are not reproducible from this repository alone. Redistribution clearance or an alternative compliant generation path for the third-party CGL-derived files, source-format compatibility, and replay of any modified public candidate are still required. No registry verdict, external operator reproduction, DOI, or independent human peer review is asserted. Work 14 GRH-proof integration is on hold and outside this record.

AI systems assisted derivation, formalization, numerical certification, and critical review. The author directed the research and reviewed its conceptual structure, assumptions, conclusions and reported verification results. No independent human verification of every proof step is claimed.

This author-owned explanatory record is offered under CC BY 4.0. Existing source licenses and third-party rights remain unchanged. No license is granted here for third-party data or undistributed artifacts.
