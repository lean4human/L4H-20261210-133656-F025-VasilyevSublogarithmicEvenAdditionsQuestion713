import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Interval.Finset.Nat

open scoped Function

/-- The positive odd integers, viewed as a subset of the natural numbers. -/
def VasilyevQuestion713.odds : Set ℕ := {x | x % 2 = 1}

/-- The positive even integers, viewed as a subset of the natural numbers. -/
def VasilyevQuestion713.evens : Set ℕ := {x | 0 < x ∧ x % 2 = 0}

/-- The ceiling of three halves of the input. -/
def VasilyevQuestion713.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The ceiling of half the input. -/
def VasilyevQuestion713.D (x : ℕ) : ℕ := (x + 1) / 2

/-- Take the up step at members of S and the down step elsewhere. -/
noncomputable def VasilyevQuestion713.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevQuestion713.U x else VasilyevQuestion713.D x

/-- The number of members of A in the closed interval from 1 to N. -/
noncomputable def VasilyevQuestion713.initialCount (A : Set ℕ) (N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).filter (fun x => x ∈ A)).card

/-- The existence question in the first sentence of Question 7.13, arXiv:2611.20344v2. -/
def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, A ⊆ VasilyevQuestion713.evens ∧
    Filter.Tendsto
      (fun N : ℕ => (VasilyevQuestion713.initialCount A N : ℝ) / Real.log (N : ℝ))
      Filter.atTop (nhds (0 : ℝ)) ∧
    (∃ x₀ : ℕ, 0 < x₀ ∧
      Filter.Tendsto
        (fun n : ℕ => (VasilyevQuestion713.T (VasilyevQuestion713.odds ∪ A))^[n] x₀)
        Filter.atTop Filter.atTop)
