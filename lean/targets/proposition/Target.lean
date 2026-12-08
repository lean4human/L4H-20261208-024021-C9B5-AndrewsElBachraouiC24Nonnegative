import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries
open scoped BigOperators

/-- The formal series inverse of `1 - X ^ d` for `d > 0`. -/
noncomputable def AndrewsElBachraouiC24.geom (d : ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun t => if d ∣ t then 1 else 0

/-- The truncation of equation (1.2) used to read degrees through `n` at `(k,m) = (2,4)`. -/
noncomputable def AndrewsElBachraouiC24.trunc (n : ℕ) : PowerSeries ℤ :=
  ∑ j ∈ Finset.range (n + 1), X ^ (4 * (2 * j + 1)) *
    ∏ i ∈ Finset.range (n + 1),
      ((1 - X ^ (2 * j + 2 + 2 * i)) * (1 - X ^ (2 * j + 4 + 2 * i)) *
        AndrewsElBachraouiC24.geom (2 * j + 1 + 2 * i) ^ 2)

/-- The coefficient `C'(2,4,n)` in equation (1.2). -/
noncomputable def AndrewsElBachraouiC24.coeff (n : ℕ) : ℤ :=
  PowerSeries.coeff n (AndrewsElBachraouiC24.trunc n)

/-- Conjecture 2 of Andrews and El Bachraoui, arXiv:2507.09276v1, §2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 ≤ AndrewsElBachraouiC24.coeff n
