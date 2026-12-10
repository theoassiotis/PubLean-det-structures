module
public import DetStructures.TwoLevel.UpperProcess
public import DetStructures.TwoLevel.Doob

/-! Theorem 2.20 on the two-level carrier, with all finite-dimensional
upper-process laws and the endpoint conditional-density factorisation. -/
@[expose] public section
noncomputable section
namespace DetStructures

/-- The complete source target, from the independently constructed
stochastic two-level Doob semigroup and the proved Markov-function bridge. -/
theorem theorem220 : Theorem220 :=
  theorem220_of_doobTwo_stochastic (fun E n _ => doobTwo_stochasticSemigroup E n)

end DetStructures
