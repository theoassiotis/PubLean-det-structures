# Corrections, proof routes and scope

The locations refer to arXiv:1910.09500v3. Lean identifiers have prefix `DetStructures` unless indicated. [Paper](https://arxiv.org/pdf/1910.09500v3) · [Correspondence](CORRESPONDENCE.md)

## Printed formulas

| ID | Paper location and issue | Reading, justification and effect |
| --- | --- | --- |
| E1 | Proposition 3.1 and Lemma 3.7 start the biorthogonality range at degree one. | Use `0 ≤ i,j ≤ n−1`. Formula (30) pairs degree zero as well, including at depth one. `biorthogonal_hasSum` proves the required pairing for every natural degree. This supplies the degree-zero term in Theorem 1.7. |
| E2 | Proposition 3.1 defines the transfer with last factor `φ_(n₂)`. | End at `φ_(n₂−1)`. Each `φ_j` advances from level `j` to `j+1`, so `CV.spatialConvolution` uses exactly `n₂−n₁` steps. This fixes the spatial-transfer term used in the packed kernel. |
| E3 | Definition 2.25 uses rates at integer sites, while Definition 1.1 supplies rates on nonnegative integers. | `IntegerGraphTarget` takes any positive extension agreeing on the nonnegative sites. A lower row interlacing a nonnegative upper row stays nonnegative. Proposition 2.26's laws, and the links used by those laws, therefore depend only on the original rates. |
| E4 | Equation (28) writes `dim_(k+1)` at an `N`-particle row. | Both sides use row length `N`. `integerGraph` relates the finite predecessor recursion at that length to `h_N`, giving the dimension and normalized-link correspondence for Proposition 2.26. |
| E5 | Definition 2.9's lifted link omits the upper diagonal factor, equation (19) has a mismatched product index, and the domain of the lift after (21) is one level too low. | Include the factor `1[z=x]`, multiply over all lower particles, and take the domain to be the upper chamber. The printed support condition and (23) require these readings. `UpperProcess.fibreLink` implements this lift for the linked FDD and endpoint law of Theorem 2.20. |
| E6 | Equations (16) and (22) give the projected endpoint the upper row length. | Use the lower endpoint `y′ : W n`. The projection lands in the lower chamber and composes with its semigroup. `TL.lower_marginal_hasSum` and `UpperProcess.lower_doob_intertwining_hasSum` use those carriers in the two-level argument. |
| E7 | The C-block telescoping line in the proof of Proposition 2.16 prints the terminal forward difference. | The inclusive terminal cumulative sum satisfies `∇⁻F=−birth`. Telescoping the weighted C column gives `birth(xᵢ,x′ⱼ)−birth(xᵢ₊₁,x′ⱼ)`. `TL.integrated_lowerRow` computes this expression. The identity in (17) is retained. |

## Alternative proofs

**A1. Lemma 2.6 and Proposition 2.8.** The paper obtains positivity through a coalescing representation. The formalisation identifies the block determinant with the killed clock kernel through the backward equation, boundary cancellation and uniqueness on a finite endpoint box. `TwoDynamics.twoKernel_eq_clockKernel` supplies positivity and substochastic mass for the determinant. The coalescing joint CDF (10) and the standalone real-time two-level killing time are outside this proof.

**A2. Proposition 3.1 in the application to Theorem 1.7.** The finite virtual ensemble is proved algebraically and then applied to the actual packed Gibbs cutoffs. `CountableEnsemble.modelCutoffKernel_tendsto` and the cutoff event limit justify passage to the packed kernel.

## Scope and qualifications

**S1. Contours in Theorem 1.7 and §3.2.** The normalizations are the printed `(2πi)⁻¹` per contour and the displayed site-rate factors. The checked contours are nested circles. Radius invariance within this class follows from the single and double integral assembly. The general deformation to all admissible paths is outside scope.

**S2. Generic countable Proposition 3.1.** The printed nonzero partition function alone does not guarantee convergence of the transfer sums. At depth two on ℤ, take the terminal functions `δ₀,δ₁`, the level-one virtual row `δ₀+δ₁`, and ordinary transfer with `φ(x,0)=δ₀(x)`, `φ(x,2)=1`, and zero elsewhere. The partition mass is one, while propagation of the level-zero unit row to site 2 sums infinitely many ones. The finite result and the packed countable specialization have their own convergence proofs.

**S3. Remark 2.13.** The positive initial determinant sequence in Lemma 2.11 starts at `I₀=1`. At site zero all positive-degree `Iᵢ` vanish. The determinant result covers the starting-degree-zero sequence. A separate discrete Chebyshev-system statement is outside scope.

**S4. Level shifts in Remarks 2.21 and 3.3.** The dynamics in Remark 1.4 use `(λ(x)+αₙ)∇⁺`. The printed scalar shift `λ(x)∇⁺+αₙ I` supplies a different semigroup. At constant rate one and shift one, normalized zero-jump masses are respectively `e⁻²ᵗ` and `e⁻ᵗ`. The local two-rate product in Remark 2.21 also calls for `β₂` where the adjacent spectral expression writes `α₂`. These variants are outside the formalised model.
