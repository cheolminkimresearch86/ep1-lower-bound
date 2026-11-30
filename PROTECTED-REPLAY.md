# Reproducing the protected-export comparison on Linux

Use a fresh extraction, the fixed Lean 4.36.0 toolchain, a normal Linux user capable of running bubblewrap and the exact public dependencies in lake-manifest.json. Run the first block from the package root in Bash. Use a designated review account or separate machine and keep the working directory it creates under your control. This procedure uses the source tree in this ZIP. The registry separately builds its canonical Challenge in a trusted environment and fetches its own public candidate commit.

```bash
set -euo pipefail
sha256sum -c SHA256SUMS
test "$(lean --githash)" = 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
root=$(pwd -P)
prefix=$(lean --print-prefix)
export PATH="$prefix/bin:$PATH"
review=$(mktemp -d)
mkdir "$review/spec"
cp Challenge.lean "$review/spec/TrustedEP1.lean"
lake resolve-deps
mapfile -t mods < <(python3 scripts/mathlib-modules.py)
lake exe cache get "${mods[@]}"
lake build Solution
```

With the pinned public dependencies and their needed caches already present, omit only the two cache-preparation lines starting with `mapfile -t mods` and `lake exe cache get`. External packages outside the imported closure may have no populated build directory.

Use the declaration list from the reviewed package and the same ordered builtin targets used by the pinned Lake Comparator. Build the Challenge in a fresh directory, giving it only the public packages, without the candidate library in its search path. Build both exports locally. Space for the two exports on the reference machine was about 594 MB in total, in addition to dependency and build storage.

```bash
public_paths=$(python3 - "$root" <<'PY'
import json, os, pathlib, sys
root = pathlib.Path(sys.argv[1])
names = [r["name"] for r in json.loads((root/"lake-manifest.json").read_text())["packages"]]
names = [n for n in names if n != "mathlib"] + ["mathlib"]
paths = [root/".lake"/"packages"/n/".lake"/"build"/"lib"/"lean" for n in names]
if not all((root/".lake"/"packages"/n).is_dir() for n in names) or not paths[-1].is_dir():
    raise SystemExit("Run the pinned dependency/cache and build commands first")
print(os.pathsep.join(map(str, paths)))
PY
)
mapfile -t targets < <(python3 - <<'PY'
import json
c = json.load(open("comparator.json"))
q = ["Quot","Quot.mk","Quot.lift","Quot.ind"] if "Quot.sound" in c["permitted_axioms"] else []
primitive = "Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce Nat String String.mk Char optParam autoParam semiOutParam outParam".split()
print(*q, *c["theorem_names"], *c["permitted_axioms"], *primitive, *c["definition_names"], sep="\n")
PY
)
(
    cd "$review/spec"
    export LEAN_PATH="$review/spec:$public_paths"
    "$prefix/bin/lean" -o TrustedEP1.olean TrustedEP1.lean
    "$prefix/bin/leanexport" TrustedEP1 -- "${targets[@]}" > "$review/challenge.ndjson"
)
LEAN_PATH="$root/.lake/build/lib/lean:$public_paths" \
    "$prefix/bin/leanexport" Solution -- "${targets[@]}" > "$review/solution.ndjson"
sha256sum "$review/challenge.ndjson" "$review/solution.ndjson"
```

Compare the hashes with VALIDATION.md before reusing the exported files. The native judge assumes the caller established their provenance. The mandatory profile includes NanoDa and Lean’s default kernel. Use the following from the package root in the same shell.

```bash
python3 - "$review/mandatory.json" "$prefix" <<'PY'
import json, pathlib, sys
c = json.load(open("comparator.json"))
c["external_kernels"] = {"nanoda": [str(pathlib.Path(sys.argv[2])/"bin"/"nanoda_bin")]}
pathlib.Path(sys.argv[1]).write_text(json.dumps(c))
PY
"$prefix/bin/lake" comparator --config "$review/mandatory.json" \
    --challenge-from-export "$review/challenge.ndjson" \
    --solution-from-export "$review/solution.ndjson"
```

Run the additional checker on the same protected Solution with `"$prefix/bin/con-ron" --jobs=2 --verified "$review/solution.ndjson"`. The V3 local trial accepted this export using the pinned binary's default fuel. The V2 export previously exhausted fuel in `W10GridSound.margin_real`. The wrapper in the README registers the extra checker together with the required kernels. The local protected run used isolated Linux processes for the Challenge, proof build, export and judges with the same documented command blocks and pinned checker profiles. The host configuration and export hashes appear in [VALIDATION.md](VALIDATION.md).

[Palomar’s canonical Challenge and export procedures](https://github.com/PalomarRegistry/PalomarSubmission/blob/952cc3697b3f335c6cc0c21932e55ee92921dd35/docs/comparator-declaration-closure.md) · [Pinned mandatory and additional kernel profiles](https://github.com/PalomarRegistry/PalomarSubmission/blob/952cc3697b3f335c6cc0c21932e55ee92921dd35/scripts/verify_submission.py)
