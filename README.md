# Determinantal structures on interlacing arrays

Lean 4 formalisation of Theodoros Assiotis, *Determinantal structures in space inhomogeneous dynamics on interlacing arrays*, arXiv:1910.09500v3. The model has position-dependent pure-birth rates with a positive lower bound and a finite upper bound. [Paper](https://arxiv.org/abs/1910.09500v3)

- `DetStructures.theorem17` proves the fixed-time packed occupation determinant with the paper's kernel on nested circles.
- `DetStructures.theorem220` and `DetStructures.proposition222` prove the upper-row and multilevel laws, including Gibbs evolution and the finite-dimensional distributions of the projected rows.
- `DetStructures.proposition226` and `DetStructures.integerGraph` give the coherent Plancherel laws and their full-integer graph interpretation.
- `DetStructures.ArrayPath.infiniteArrayProcess` constructs the càdlàg infinite process with its exact finite-depth path laws. Its packed time marginals satisfy the determinantal formula.

Import `DetStructures` for the mathematical library. The Lean toolchain and the nine public Lake dependencies are pinned. The seven comparator statements cover the principal results and the infinite-law construction and packed marginal application. [Correspondence](CORRESPONDENCE.md) · [Corrections and proof routes](CORRECTIONS.md) · [Dependencies](DEPENDENCIES.md)

```sh
lake build
python3 verification/check.py
bash scripts/verify.sh
bash scripts/verify-comparator.sh --paranoid
```

The comparator uses Bubblewrap on Linux. See the reproduction commands and the scope of the recorded checks. [Verification](VERIFICATION.md) · [Verification report](VERIFICATION_REPORT.md)

Licensed under the Apache License, Version 2.0. [License](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md)
