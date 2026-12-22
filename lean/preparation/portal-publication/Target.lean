import Mathlib

open Filter Topology

/-- The product `q₁ q₂ ⋯ qₙ` of the first `n` terms of a basic sequence, as a real number.
Index `i` of `q` stands for the term `q_{i+1}` of the edition. -/
noncomputable def cantorPrefixProduct (q : ℕ → ℕ) (n : ℕ) : ℝ :=
  ∏ i ∈ Finset.range n, (q i : ℝ)

/-- A digit sequence of the `Q`-Cantor series space: every digit `x n` is below `q n`, and
infinitely often the digit is not the largest one `q n - 1`. -/
def IsCantorDigitSequence (q x : ℕ → ℕ) : Prop :=
  (∀ n, x n < q n) ∧ ∀ N, ∃ n, N ≤ n ∧ x n + 1 ≠ q n

/-- The map `φ_Q`: the real number `∑ xₙ / (q₁ ⋯ qₙ)` with digit sequence `x`. -/
noncomputable def cantorSeriesValue (q x : ℕ → ℕ) : ℝ :=
  ∑' n, (x n : ℝ) / cantorPrefixProduct q (n + 1)

/-- `Q_n(D)`: the sum over the start positions `j = 1, …, n` of `I_{Q,j}(D) / (q_j ⋯ q_{j+ℓ-1})`,
where `I_{Q,j}(D)` is one exactly when each digit of the block `D` is below the matching term. -/
noncomputable def cantorBlockExpectation (q : ℕ → ℕ) (D : List ℕ) (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range n,
    if ∀ i : Fin D.length, D.get i < q (j + i) then
      1 / ∏ i ∈ Finset.range D.length, (q (j + i) : ℝ)
    else 0

/-- `N_n^Q(D, x)`: the number of start positions among the first `n` at which the block `D`
occurs in the digit sequence `x`. -/
def cantorBlockCount (x : ℕ → ℕ) (D : List ℕ) (n : ℕ) : ℕ :=
  ((Finset.range n).filter (fun j => ∀ i : Fin D.length, x (j + i) = D.get i)).card

/-- `Q`-normality: every nonempty block `D` with `Q_n(D) → ∞` satisfies
`N_n^Q(D, x) / Q_n(D) → 1`. -/
def IsCantorNormal (q x : ℕ → ℕ) : Prop :=
  ∀ D : List ℕ, D ≠ [] → Tendsto (cantorBlockExpectation q D) atTop atTop →
    Tendsto (fun n => (cantorBlockCount x D n : ℝ) / cantorBlockExpectation q D n)
      atTop (𝓝 1)

/-- Uniform distribution modulo one: for all `0 ≤ a < b ≤ 1` the proportion of the first `N`
terms whose fractional part lies in `[a, b)` tends to `b - a`. -/
def IsUniformlyDistributedModOne (y : ℕ → ℝ) : Prop :=
  ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 →
    Tendsto (fun N : ℕ =>
      (((Finset.range N).filter (fun n => a ≤ Int.fract (y n) ∧ Int.fract (y n) < b)).card : ℝ)
        / N) atTop (𝓝 (b - a))

/-- `Q`-distribution normality: the sequence `(q₁ ⋯ qₙ φ_Q(x))_{n ≥ 1}` is uniformly
distributed modulo one. -/
def IsCantorDistributionNormal (q x : ℕ → ℕ) : Prop :=
  IsUniformlyDistributedModOne (fun n => cantorPrefixProduct q (n + 1) * cantorSeriesValue q x)

/-- The set `S` of basic sequences `Q` (all terms at least two) for which the `Q`-normal digit
sequences are exactly the `Q`-distribution normal ones, as a subset of the Baire space. -/
def normalityCoincidenceSet : Set (ℕ → ℕ) :=
  {q | (∀ n, 2 ≤ q n) ∧
    ∀ x : ℕ → ℕ, IsCantorDigitSequence q x →
      (IsCantorNormal q x ↔ IsCantorDistributionNormal q x)}

/-- The claim in Question 1.4 that `S` is co-analytic: its complement in the Baire space
`ℕ → ℕ` is an analytic set. -/
def wishpool_target_prop : Prop :=
  MeasureTheory.AnalyticSet normalityCoincidenceSetᶜ
