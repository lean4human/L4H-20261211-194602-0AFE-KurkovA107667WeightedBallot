import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (T : ℕ → ℕ → ℕ) (P : ℕ → ℕ → ℕ → ℕ),
    ((∀ (a b : ℕ), a < b → T a b = 0) ∧
      (∀ (a : ℕ), T a a = a + 1) ∧
      (∀ (a b : ℕ), b < a →
        T a b = Finset.sum (Finset.Icc (b + 1) a) (fun j => T a j * T j (b + 1)))) →
    ((∀ (r m : ℕ), 1 ≤ r → P r 1 m = 1) ∧
      (∀ (r k m : ℕ), 1 < k → k < r →
        P r k m = P (r - 1) k m + (r + m) * P r (k - 1) m) ∧
      (∀ (r m : ℕ), 2 ≤ r →
        P r r m = (r + m) * P r (r - 1) m)) →
    ∀ (n m : ℕ), T (n + m) m = (n + m + 1) * P (n + 1) (n + 1) m
