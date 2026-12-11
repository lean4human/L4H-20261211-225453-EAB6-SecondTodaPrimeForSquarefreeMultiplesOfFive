import Mathlib

def wishpool_target_prop : Prop :=
  let todaPrimes (n : ℕ) : Finset ℕ :=
    (Finset.range (4 * n + 2)).filter fun p =>
      p.Prime ∧ Odd p ∧ p - 1 ∣ 4 * n ∧ Nat.Coprime p (4 * n / (p - 1))
  ∀ a : ℕ, 0 < a → Odd a → Squarefree a → Nat.Coprime a 15 →
    2 ≤ (todaPrimes (5 * a)).card
