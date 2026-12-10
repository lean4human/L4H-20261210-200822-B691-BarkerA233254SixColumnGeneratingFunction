import Mathlib

private def hardin233254Earlier {n : ℕ} (A : Fin n × Fin 6 → Fin 6)
    (i : Fin n) (j : Fin 6) (c : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ A (r, k) = c

private def hardin233254Legal {n : ℕ} (A : Fin n × Fin 6 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ (i : Fin n) (j : Fin 5),
    A (i, j.castSucc) ≠ A (i, j.succ) ∧
      (A (i, j.castSucc)).val + (A (i, j.succ)).val ≠ 5) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n) (j : Fin 5),
    A (i, j.succ) ≠ A (⟨i.val + 1, h⟩, j.castSucc) ∧
      (A (i, j.succ)).val + (A (⟨i.val + 1, h⟩, j.castSucc)).val ≠ 5) ∧
  (∀ (i : Fin n) (j : Fin 6),
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4) → hardin233254Earlier A i j 1) ∧
      (A (i, j) = 3 → hardin233254Earlier A i j 2))

noncomputable def hardin233254Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (hardin233254Legal (n := n))).card

open PowerSeries in
def wishpool_target_prop : Prop :=
  (1 - 64 * X) * (1 - 1600 * X + 368640 * X ^ 2 - 21233664 * X ^ 3) *
    (PowerSeries.mk fun n => (hardin233254Count n : ℤ)) =
      8 * X * (17 - 7488 * X + 974848 * X ^ 2 - 40108032 * X ^ 3)
