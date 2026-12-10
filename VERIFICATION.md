# Verification

Use the pinned Lean release and Python 3.11 or later. Comparator also requires Linux, Git and Bubblewrap with working user namespaces.

```sh
python3 verification/check.py
lake build
bash scripts/verify.sh
bash scripts/verify-comparator.sh --paranoid
```

The Python source check validates the file inventory and hashes, executable Lean token contracts, local import closure, pinned public packages, exact comparator statement signatures and challenge-only placement of proof placeholders. It runs without Lean or network access. The ordinary Lake build compiles the production library.

The verification wrapper invokes Lean 4.35.0's `lake comparator` with Bubblewrap enabled. Comparator builds and exports `Challenge` and `Solution`, compares the seven statements and their dependencies, checks the permitted axioms and runs the Lean kernel. The `--paranoid` option, also available as `--independent`, adds Lean paranoid, Lean4Lean, Nanoda, Con-Leche and Con-Ron. The permitted foundational axioms are `propext`, `Classical.choice` and `Quot.sound`.

The challenge imports the graph and path-space definitions with their supporting lemmas. The proof exports are supplied by the Solution module. The seven `sorry` placeholders in `comparators/Challenge.lean` specify the challenges and are outside the default production target. [Challenge](comparators/Challenge.lean) · [Solution](comparators/Solution.lean) · [Configuration](comparators/comparator.json)

After comparison, the wrapper runs the ordinary build and loads `verification/Check.lean` against the proved solution. This file consumes the full statement types and prints the axiom closures of the compared exports and the indicated production declarations. Each run writes commands, output and exit statuses under `.lake/release-verification`. [Statement ledger](verification/statements.json) · [Verification report](VERIFICATION_REPORT.md)
