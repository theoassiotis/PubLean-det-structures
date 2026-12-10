# Verification report

The mathematical snapshot and the exact Lean and dependency pins are recorded in the source manifest. The seven compared signatures are listed in the statement ledger. [Source manifest](verification/source.json) · [Exact statements](verification/statements.json)

## Recorded checks

| Check | Result and scope |
| --- | --- |
| Historical ordinary project build | Passed, 3,484 Lake jobs. The seven production warnings are recorded in the build excerpt. [Build excerpt](verification/evidence/ordinary-build.txt) |
| Historical sandboxed Comparator | Passed for all seven statements with the default Lean kernel. The final acceptance covers statement agreement, permitted axioms and kernel acceptance. [Verdict](verification/evidence/comparator-verdict.txt) |
| Historical sandboxed Comparator, paranoid mode | Passed. All 229 production modules were rebuilt with pinned dependency artifacts. Lean paranoid, Lean4Lean, Nanoda, Con-Leche, Con-Ron and Lean default accepted. [Verdicts](verification/evidence/paranoid-verdict.txt) |
| Historical axiom audit | All seven solution exports used only `propext`, `Classical.choice` and `Quot.sound`. [Axiom output](verification/evidence/axioms.txt) |
| Historical production axiom audit | All 81 probed declaration closures use only the three permitted axioms. [Axiom output](verification/evidence/production-axioms.txt) |
| Historical project-module kernel replay | Passed for 229 project modules through Lean's replay checker. The pinned dependency artifacts served as imports. [Replay record](verification/evidence/project-kernel-replay.txt) |
| Historical direct sandbox launch | The direct host run returned exit 1 at Bubblewrap UID mapping, before proof checking. The successful comparisons used Bubblewrap in an isolated Linux container. [Launcher output](verification/evidence/native-launcher.txt) |
| Historical sandbox runtime controls | Comparator rejected a toy statement mismatch and a toy forbidden axiom, both with exit 1. The controls test rejection behavior. [Control output](verification/evidence/runtime-controls.txt) |

Historical evidence applies to the same executable mathematical source, comparison statements, comparator configuration and pins. Production sources were compared by executable token stream and non-comment layout. The comparator Lean inputs and JSON configuration were compared byte for byte. The comparator directory moved to `comparators/` and the corresponding Lake source directories and command-line path use that location. [Source binding](verification/evidence/source-binding.json)

Comparator and build excerpts retain the reported verdicts and relevant diagnostics. The record gives hashes of the archived logs before excerpting and the actual exit statuses. [Archival log hashes](verification/evidence/archival-hashes.json) · [Exit statuses](verification/evidence/status.tsv)

## Source package checks

The source snapshot checks confirm the package inventory and hashes, Lean token contracts, local import closure, public dependency pins, agreement of the seven challenge and solution signatures with their statement ledger, and challenge-only placement of proof placeholders. Documentation references and the archive inventory were checked separately. The new exact-type consumer elaborated against existing pinned production and solution objects. It reported only the three permitted axioms for all 16 exports it checks. This check exercised the consumer against those compiled imports. [Consumer output](verification/evidence/cached-statement-check.txt) The historical results above provide verification evidence for the mathematical snapshot. This package has no fresh clean-build or Comparator verdict of its own. [Reproduction commands](VERIFICATION.md)
