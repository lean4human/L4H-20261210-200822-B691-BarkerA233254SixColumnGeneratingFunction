-- trureturing-ref: 17f9291b38539eee5027e60fa1c88079a7a7191f
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233254TriangleStrip

open D5.S3.Combinatorics.TraceAvoidingArrays

private def earlier {n : ℕ} (A : Fin n × Fin 6 → Fin 6)
    (i : Fin n) (j : Fin 6) (c : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ A (r, k) = c

private def legal {n : ℕ} (A : Fin n × Fin 6 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ (i : Fin n) (j : Fin 5),
    A (i, j.castSucc) ≠ A (i, j.succ) ∧
      (A (i, j.castSucc)).val + (A (i, j.succ)).val ≠ 5) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n) (j : Fin 5),
    A (i, j.succ) ≠ A (⟨i.val + 1, h⟩, j.castSucc) ∧
      (A (i, j.succ)).val + (A (⟨i.val + 1, h⟩, j.castSucc)).val ≠ 5) ∧
  (∀ (i : Fin n) (j : Fin 6),
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4) → earlier A i j 1) ∧
      (A (i, j) = 3 → earlier A i j 2))

private theorem count_eq (n : ℕ) :
    hardin233254Count n = HardinA233254TriangleStrip.a n := by
  classical
  unfold hardin233254Count HardinA233254TriangleStrip.a
  congr 1
  ext A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  change legal A ↔
    HardinA233251TriangleStrip.widthLegal HardinA233254TriangleStrip.rowLegal
      (fun c d => ∀ j : Fin 5,
        c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 5) A
  simp [legal, earlier, HardinA233251TriangleStrip.widthLegal,
    HardinA233254TriangleStrip.rowLegal, HardinA233251TriangleStrip.widthNormal]
  intro x hx h0 hrow hdiag
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [count_eq] using HardinA233254TriangleStrip.result
