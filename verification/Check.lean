import Solution

noncomputable section

open DetStructures DetStructures.ArrayPath MeasureTheory
open scoped BigOperators NNReal ENNReal
attribute [local instance] Classical.propDecidable

example :
  ∀ E : Environment, ∀ t : ℝ, 0 ≤ t →
    (∃! μ : Measure InfiniteState, PackedLaw E t μ) ∧
    ∀ μ : Measure InfiniteState, PackedLaw E t μ →
      ∀ R r : ℝ, GoodContours E R r → Correlations μ (kernel E t R r) :=
  DetComparator.theorem17

example :
  ∀ E : Environment, ∀ n : ℕ, 0 < n →
    StochasticSemigroup (doobTwo E n) ∧
    StochasticSemigroup (chamberKM E (n + 1)) ∧
    ∀ μ : PMF (W (n + 1)),
      CountingProbability (twoInitial E μ) ∧
      (∀ (m : ℕ) (times : Fin (m + 1) → ℝ),
        (∀ j, 0 ≤ times j) → Monotone times →
        ∀ x : Fin (m + 1) → W (n + 1),
          (∑' q : Fin (m + 1) → TwoLevel n,
            if (fun j => (q j).val.2) = x then fdd (doobTwo E n) (twoInitial E μ) times q
            else 0) =
          fdd (chamberKM E (n + 1)) (fun y => (μ y).toReal) times x) ∧
      (∀ t, 0 ≤ t → ∀ q : TwoLevel n,
        (∑' q₀, twoInitial E μ q₀ * doobTwo E n t q₀ q) =
          (∑' x₀ : W (n + 1), (μ x₀).toReal *
            doobKM E (n + 1) t x₀.val (upperRow q)) *
            doobLink E (upperRow q) (lowerRow q)) :=
  DetComparator.theorem220

example :
  ∀ E : Environment, ∀ N : ℕ, ∀ μ : PMF (W (N + 1)),
    CountingProbability (gibbs E N (rowDensity μ)) ∧
    (∀ k : Fin (N + 1), StochasticSemigroup (chamberKM E (k.val + 1))) ∧
    (∀ t, 0 ≤ t → ∀ a : State (N + 1),
      (∑' a₀, gibbs E N (rowDensity μ) a₀ * pushBlock E (N + 1) t a₀ a) =
        gibbs E N (evolveTop E μ t) a) ∧
    (∀ (k : Fin (N + 1)) (m : ℕ) (times : Fin (m + 1) → ℝ),
      (∀ j, 0 ≤ times j) → Monotone times →
      ∀ x : Fin (m + 1) → W (k.val + 1),
        (∑' a : Fin (m + 1) → State (N + 1),
          if (fun j => row (a j) k.val) = (fun j => (x j).val) then
            fdd (pushBlock E (N + 1)) (gibbs E N (rowDensity μ)) times a else 0) =
          fdd (chamberKM E (k.val + 1)) (fun y => initialRow E N μ k y.val) times x) :=
  DetComparator.proposition222

example :
  ∀ E : Environment, ∀ t : ℝ, 0 ≤ t →
    (∀ n : ℕ, 0 < n → CountingProbability
      (fun y : W n => doobKM E n t (fun i => i.val) y.val)) ∧
    ∀ n : ℕ, 0 < n → ∀ y : W n,
      (∑' x : W (n + 1),
        doobKM E (n + 1) t (fun i => i.val) x.val * doobLink E x.val y.val) =
      doobKM E n t (fun i => i.val) y.val :=
  DetComparator.proposition226

example :
  ∀ E : Environment, ∀ rateExt : ℤ → ℝ,
    (∀ z, 0 < rateExt z) → (∀ x : ℕ, rateExt (x : ℤ) = E.rate x) →
    (∀ n : ℕ, ∀ x : IntegerW (n + 1),
      CountingProbability (fun y : IntegerW n => integerDoobLink rateExt x.val y.val)) ∧
    (∀ n : ℕ, ∀ x : W n,
      integerDimension rateExt n (embedRow x.val) = h E n x.val) ∧
    (∀ n : ℕ, ∀ x : W (n + 1), ∀ y : IntegerW n,
      integerDoobLink rateExt (embedRow x.val) y.val =
        if PositiveIntegerRow y.val then doobLink E x.val (natRow y.val) else 0) ∧
    (∀ t : ℝ, 0 ≤ t → ∀ n : ℕ, 0 < n →
      CountingProbability (integerPlancherel E n t) ∧
      ∀ y : IntegerW n,
        (∑' x : IntegerW (n + 1),
          integerPlancherel E (n + 1) t x * integerDoobLink rateExt x.val y.val) =
        integerPlancherel E n t y) :=
  DetComparator.integerGraph

example :
  ∀ (E : Environment) (ρ : (N : ℕ) → PMF (State N)),
    (∀ N : ℕ, (ρ (N + 1)).map (project N) = ρ N) →
    (∀ (N : ℕ) (a : State N), ρ N a ≠ 0 → Admissible a) →
      ∃! μ : Measure Space, (IsProbabilityMeasure μ ∧
        ∀ (N m : ℕ) (times : Fin (m + 1) → ℝ≥0), Monotone times →
          ∀ a : Fin (m + 1) → State N,
            μ {ω | (fun j => restrict N (eval (times j) ω)) = a} =
              ENNReal.ofReal (fdd (pushBlock E N) (fun b => (ρ N b).toReal)
                (fun j => (times j : ℝ)) a)) :=
  DetComparator.infiniteArrayProcess

example :
  ∀ E : Environment,
    (∃! μ : Measure Space, ProcessLaw E (fun N => PMF.pure (packed N)) μ) ∧
    ∀ μ : Measure Space,
    ProcessLaw E (fun N => PMF.pure (packed N)) μ →
    ∀ (t : ℝ), 0 ≤ t → ∀ R r : ℝ, GoodContours E R r →
      (IsProbabilityMeasure (μ.map (eval t)) ∧ ∀ (N : ℕ) (a : State N),
        (μ.map (eval t)) (restrict N ⁻¹' {a}) =
          ENNReal.ofReal (pushBlock E N t (packed N) a)) ∧
      ∀ (k : ℕ), 0 < k → ∀ z : Fin k → Point, Function.Injective z →
        (((μ.map (eval t)) {a | ∀ i, Occupied a (z i)}).toReal : ℂ) =
          Matrix.det (fun i j => kernel E t R r (z i) (z j)) :=
  DetComparator.packedPathCorrelations

#print axioms DetComparator.theorem17
#print axioms DetComparator.theorem220
#print axioms DetComparator.proposition222
#print axioms DetComparator.proposition226
#print axioms DetComparator.integerGraph
#print axioms DetComparator.infiniteArrayProcess
#print axioms DetComparator.packedPathCorrelations
#print axioms DetStructures.theorem17
#print axioms DetStructures.theorem220
#print axioms DetStructures.proposition222
#print axioms DetStructures.proposition226
#print axioms DetStructures.integerGraph
#print axioms DetStructures.ArrayPath.infiniteArrayProcess
#print axioms DetStructures.ArrayPath.processLaw_packed_correlations
#print axioms DetStructures.ArrayPath.packedProcess_correlations
#print axioms DetStructures.ArrayPath.processMeasure_finitePathLaw
