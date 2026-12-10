module

public import DetStructures.Intertwining
public import DetStructures.Packed

/-! Proposition 2.26, arXiv:1910.09500v3, on the natural chambers.
The consistency law follows from the checked cross-level intertwining and
the packed link's exact point-mass identity. -/
@[expose] public section
noncomputable section
set_option backward.isDefEq.respectTransparency false
attribute [local instance] Classical.propDecidable
open scoped BigOperators
namespace DetStructures

/-- The positive-chamber Plancherel family is a probability family
and is coherent under the normalized links. -/
theorem proposition226 : Proposition226 := by
  intro E t ht
  constructor
  · intro n _
    have hs := chamberKM_stochasticSemigroup E n
    exact ⟨fun y => hs.1 t ht (packedChamber n) y, hs.2.1 t ht (packedChamber n)⟩
  · intro n _ y
    have hi := chamberKM_link_intertwining E n t ht (packedChamber (n + 1)) y
    change (∑' x : W (n + 1), chamberKM E (n + 1) t (packedChamber (n + 1)) x *
      doobLink E x.val y.val) = chamberKM E n t (packedChamber n) y
    rw [hi.2.2]
    simp only [doobLink_packed, delta]
    rw [tsum_eq_single (packedChamber n)]
    · simp
    · intro w hw
      simp [Ne.symm hw]

end DetStructures
