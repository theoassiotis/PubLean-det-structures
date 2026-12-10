module

public import DetStructures.BirthContour
public import DetStructures.BirthDuality
public import DetStructures.Uniformization.Semigroup
public import DetStructures.Harmonic

/-! Birth kernel, spectral expansion, duality and harmonic determinant. -/

public section
namespace DetStructures

/-- Section 2.1: the constructed stochastic birth chain, spectral equation (8),
and Lemma 2.2, with the exact definitions and no outside inputs. -/
theorem birthFoundation : BirthFoundationTarget := by
  intro E
  exact ⟨birth_stochasticSemigroup E,
    fun t ht x y => birth_contour E t ht x y,
    fun t ht x y => birth_duality E t ht x y⟩

end DetStructures
