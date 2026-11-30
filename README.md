# EP1 lower bound

For every continuous, even, nonnegative integrable real function on the real line whose Fourier transform is nonpositive on |u| ≥ 1, the EP1 cost is at least **1.3200964896831 × h(0)**. This includes h(0) = 0. The set of normalized costs obtained from h(0) > 0 is nonempty and bounded below, and its infimum is at least 1.3200964896831. Both statements are unconditional.

[Challenge.lean](Challenge.lean) defines the Fourier integral, cost, admissibility and attainable ratios in 52 lines. It imports two Mathlib modules. [Solution.lean](Solution.lean) defines the same four helpers independently and proves the challenge using the 80 supporting source modules in this directory. The two deliberate theorem placeholders live only in the challenge. The four helper specifications are reflexive proofs on both sides.

## Reproduce

On x86-64 Linux, use the pinned Lean 4.36.0 toolchain through elan, Git, Bash, Python 3 and bubblewrap, with enough disk space for the toolchain and the public Mathlib cache. The Lake manifest pins Mathlib and its eight transitive packages. There are no data downloads for the proof and no project binaries in the archive.

```bash
sha256sum -c SHA256SUMS
python3 scripts/check-lean-sources.py
./scripts/verify-comparator.sh
```

The last command checks the independent-kernel executables, fetches the standard library caches for the directly imported Mathlib modules, and invokes the toolchain's real `lake comparator` with Lean's own replay plus the bundled NanoDa and con-ron kernels registered. If the target-specific cache has already been installed, use `./scripts/verify-comparator.sh --no-cache`. The underlying package build is `lake build Challenge Solution`. The two modules must be built independently because they declare identical names. To inspect the local registry configuration checks with a separate checkout of PalomarSubmission at commit `952cc3697b3f335c6cc0c21932e55ee92921dd35`, run:

```bash
python3 tools/registry_preflight.py /path/to/PalomarSubmission
```

[Validation record](VALIDATION.md) identifies exactly which checks were run on this candidate. For the isolated native controls, run `python3 tools/comparator_controls.py /path/to/new-controls-directory` with the pinned toolchain installed. The control runner first calls Lake update in each core-only fixture to create the manifest required by Lean 4.36. It checks a positive control and requires the actual Comparator to reject a changed theorem constant and a theorem using an additional mathematical axiom. The local scripts are intended for review. Registry review separately obtains the canonical Challenge closure and verifies a public repository commit in its own sandbox.

The one-shot template wrapper also requests the additional con-ron kernel. For the separately tested mandatory profile, use the Linux commands in [PROTECTED-REPLAY.md](PROTECTED-REPLAY.md).

## Local native verification

On 29 November 2026 KST a clean Linux source build of the V3 proof produced the protected Solution export. Lean 4.36.0's Comparator accepted the six contracts against a separate mathlib-only Challenge. NanoDa, Lean's default kernel and the additional con-ron verified profile accepted the same Solution. The review used a restored environment containing pinned public dependencies. The V2 export had exhausted con-ron's reduction fuel in `W10GridSound.margin_real`. The V3 change is in the proof of that declaration and its local helpers.

The [validation record](VALIDATION.md) gives the tested export hashes, controls and scope of these results. Replication by an independent operator and review by the registry remain open.

## Statement correspondence

| Primitive or result | Connection to the parent proof |
|---|---|
| `EP1.transform` | The real part of the Lebesgue integral against exp(−2πixu). `W10EPRaw.fourier_integral` identifies it with the parent Fourier convention. `W10EPFour.hat_zero` identifies its value at zero with the integral of h. |
| `EP1.cost` | The matrix-free comparison uses the transform at zero and its weighted integral over the closed band [−1,1]. The proof replaces the set integral by the oriented interval integral using equality of the Lebesgue integrals on Icc and Ioc. |
| `EP1.Admissible` | Evenness is pointwise; nonnegativity holds everywhere. The Fourier sign restriction includes both endpoints. The class imposes neither a sign inside the band nor a separate integrability assumption on the transform. |
| `EP1.homogeneous_lower` | Selected Pair Energy, Appendix A.2. The proof calls `W10EPZero.full_integral`. For h(0)=0 the parent proves nonnegativity of the cost. For h(0)>0 it invokes `W10CMREnd.full_EP1`. |
| `EP1.ratios`, `EP1.normalized_lower` | The carrier contains every quotient cost(h)/h(0) in the specified class with h(0)>0. `W10EPInfimum.ratios_nonempty` supplies an admissible test, `ratios_bdd` proves boundedness below and `W10CMREnd.infimum_lower` proves the numerical bound. |

In the main proof, `W10Grid20.finite_coefficients` uses exact rational bounds for the finite trigonometric tests. The origin mass and all integral Fourier frequencies are controlled by `W10CertifiedGrid20.origin_mass` and `all_fourier_nonnegative`. `W10DualRealPairing.real_pairing` handles Schwartz pairing. `W10CertifiedGrid20.schwartz_lower` supplies the inequality on this class, and `W10EPDensity.full_class` extends it to the original tests. The companion project's general complex pairing and the secondary grid theorem have wider scopes. This import closure uses the real-even pairing required for the result.

The `*_spec` entries in comparator.json display all four helper meanings as named theorems. The configuration intentionally leaves `definition_names` empty. At this toolchain's Comparator interface, listing a helper as a compared definition permits a different body of the same type and safety. Ordinary definitions in the closure of the compared theorem statements are checked transitively. See the [registry's closure explanation](https://github.com/PalomarRegistry/PalomarSubmission/blob/952cc3697b3f335c6cc0c21932e55ee92921dd35/docs/comparator-declaration-closure.md).

## Scope and attribution

Cheolmin Kim, *Selected Pair Energy and Simple Critical-Line Zeros of Finite Linear Combinations of Dirichlet L-Functions*, Appendix A.2. The parent manuscript discloses AI-assisted derivation, formalization and review. This candidate's statement, wrappers, packaging and technical audit were developed with OpenAI Codex. The author directed the research, selected its scope and reviewed its conceptual structure, assumptions, conclusions and reported verification results. No independent human verification of every proof step is claimed.

Carneiro, Milinovich and Ramos, §2 (2.1) and (2.3), define this cost and normalized infimum. For h(0)>0 their explicit nonzero condition follows immediately. Their Lemma 14 reports an upper estimate for a linear-programming problem associated with Chirre, Gonçalves and de Laat; Proposition 15 transfers that upper estimate to EP1. This candidate proves the lower estimate using the project's periodic dual witness. It does not certify the exact optimum. [CMR v2](https://arxiv.org/abs/2310.01913v2)

The manuscript's separate EP1 upper bound and its Dirichlet simple-zero conclusion require a CGL witness; the latter also requires componentwise GRH. Neither is a target here. The necessary grid constants are encoded in Lean from the project's own certificates. The package distribution contains no CGL or standalone JSON numerical witness data. License scopes and the remaining publication decisions are recorded in [NOTICE](NOTICE) and [RIGHTS.md](RIGHTS.md). This release candidate updates rights and descriptive metadata only. The proof sources, verification programs and configuration are unchanged. The historical kernel receipt applies to the original frozen ZIP, not a new run of this archive. No Palomar registration or external operator reproduction is claimed.
