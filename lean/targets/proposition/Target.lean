import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Order.Interval.Finset.Nat

open scoped BigOperators

/-- A signed coordinate step `±e_j` in the 3-dimensional cubic lattice: an axis and a sign. -/
abbrev FlorezYzStep := Fin 3 × Bool

/-- A path of length `k` is a sequence of `k` steps starting at the origin. -/
abbrev FlorezYzPath (k : ℕ) := Fin k → FlorezYzStep

/-- `V_r`: the coordinate vector after the first `r` steps. -/
def florezYzPartialSum {k : ℕ} (P : FlorezYzPath k) (r : ℕ) : Fin 3 → ℤ := fun c =>
  ∑ i : Fin k, if (i : ℕ) < r ∧ (P i).1 = c then (if (P i).2 then 1 else -1) else 0

/-- Printed `C_3^+(k)`: the third coordinate of `V_r` is non-negative for all
`0 < r ≤ k`, and the third coordinate of `V_k` is zero. -/
def FlorezYzInCThreePlus {k : ℕ} (P : FlorezYzPath k) : Prop :=
  (∀ r : Fin (k + 1), 0 < (r : ℕ) → 0 ≤ florezYzPartialSum P r 2) ∧ florezYzPartialSum P k 2 = 0

/-- "Completely contained in the yz-plane": every vertex `V_r`, `0 < r ≤ k`,
has first coordinate zero. -/
def FlorezYzInPlane {k : ℕ} (P : FlorezYzPath k) : Prop :=
  ∀ r : Fin (k + 1), 0 < (r : ℕ) → florezYzPartialSum P r 0 = 0

instance instDecidablePredFlorezYzInCThreePlus {k : ℕ} : DecidablePred (@FlorezYzInCThreePlus k) := fun P => by
  unfold FlorezYzInCThreePlus
  infer_instance

instance instDecidablePredFlorezYzInPlane {k : ℕ} : DecidablePred (@FlorezYzInPlane k) := fun P => by
  unfold FlorezYzInPlane
  infer_instance

/-- The number of paths in `C_3^+(k)` completely contained in the yz-plane. -/
def florezYzCount (k : ℕ) : ℕ :=
  (Finset.univ.filter fun P : FlorezYzPath k => FlorezYzInCThreePlus P ∧ FlorezYzInPlane P).card

/-- The printed right-hand side `Σ_{i=1}^{k+1} C(2i,i) C(k,i-1)/(i+1)`
(each summand's division is exact). -/
def florezYzFormula (k : ℕ) : ℕ :=
  ∑ i ∈ Finset.Icc 1 (k + 1), Nat.choose (2 * i) i * Nat.choose k (i - 1) / (i + 1)

/-- Conjecture 2 as printed: for `k ≥ 1`, the yz-plane count equals the binomial sum. -/
def wishpool_target_prop : Prop := ∀ k, 1 ≤ k → florezYzCount k = florezYzFormula k
