import Mathlib

open scoped BigOperators

/-- Count drops between positions at distance k. -/
noncomputable def DavisWidthDescentDifferenceTarget.widthDescents
    {n : ℕ} (k : ℕ) (σ : Equiv.Perm (Fin n)) : ℕ :=
  (Finset.univ.filter fun i : Fin n =>
    ∃ h : i.val + k < n, σ ⟨i.val + k, h⟩ < σ i).card

/-- The Eulerian polynomial as the ordinary descent enumerator. -/
noncomputable def DavisWidthDescentDifferenceTarget.eulerian (m : ℕ) : LaurentPolynomial ℤ :=
  ∑ τ : Equiv.Perm (Fin m),
    LaurentPolynomial.T (DavisWidthDescentDifferenceTarget.widthDescents 1 τ : ℤ)

/-- The Laurent enumerator of the difference between the two descent counts. -/
noncomputable def DavisWidthDescentDifferenceTarget.G (n k : ℕ) : LaurentPolynomial ℤ :=
  ∑ σ : Equiv.Perm (Fin n),
    LaurentPolynomial.T
      ((DavisWidthDescentDifferenceTarget.widthDescents k σ : ℤ) -
        DavisWidthDescentDifferenceTarget.widthDescents (n - k) σ)

/-- Davis's Conjecture 9 for every coprime pair with 1 ≤ k < n. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 1 ≤ k → k < n → Nat.Coprime k n →
    DavisWidthDescentDifferenceTarget.G n k =
      (n : LaurentPolynomial ℤ) * LaurentPolynomial.T (1 - (k : ℤ)) *
        DavisWidthDescentDifferenceTarget.eulerian (n - 1)
