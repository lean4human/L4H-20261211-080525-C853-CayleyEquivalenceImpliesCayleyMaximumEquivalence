import Mathlib

def wishpool_target_prop : Prop :=
  let rankedWord (n k : ℕ) := {w : Fin n → Fin k // Function.Surjective w}
  let cayleyWord (n : ℕ) := Σ k : ℕ, rankedWord n k
  let contains {m n a k : ℕ} (p : Fin m → Fin a) (w : Fin n → Fin k) : Prop :=
    ∃ positions : Fin m → Fin n, StrictMono positions ∧
      ∀ i j : Fin m, i < j →
        ((w (positions i) < w (positions j) ↔ p i < p j) ∧
         (w (positions i) = w (positions j) ↔ p i = p j))
  let totalCount {m : ℕ} (p : cayleyWord m) (n : ℕ) : ℕ :=
    Nat.card {w : cayleyWord n // ¬ contains p.2.1 w.2.1}
  let exactCount {m : ℕ} (p : cayleyWord m) (n k : ℕ) : ℕ :=
    Nat.card {w : rankedWord n k // ¬ contains p.2.1 w.1}
  ∀ (m : ℕ) (p q : cayleyWord m),
    (∀ n : ℕ, totalCount p n = totalCount q n) →
    ∀ n k : ℕ, exactCount p n k = exactCount q n k
