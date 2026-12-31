import Problem

open Filter

theorem solution : ScalarDecay.Problem := by
  intro a ha x hx
  let V : ℕ → ℝ := fun k => (x k)^2
  have ha2 : a^2 < 1 := by
    nlinarith [sq_abs a, mul_pos (sub_pos.mpr ha) (show 0 < 1 + |a| by positivity)]
  have step (k : ℕ) : V (k + 1) = a^2 * V k := by
    simp only [V, hx k, mul_pow]
  have dec : Antitone V := by
    apply antitone_nat_of_succ_le
    intro k
    rw [step]
    exact mul_le_of_le_one_left (sq_nonneg (x k)) ha2.le
  have lower : BddBelow (Set.range V) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact sq_nonneg (x k)
  -- The energy and its shift have the same limit.
  let L := ⨅ k, V k
  have lim : Tendsto V atTop (nhds L) := tendsto_atTop_ciInf dec lower
  have shift : Tendsto (fun k => V (k + 1)) atTop (nhds L) :=
    lim.comp (tendsto_add_atTop_nat 1)
  have scaled : Tendsto (fun k => V (k + 1)) atTop (nhds (a^2 * L)) := by
    simp only [step]
    exact tendsto_const_nhds.mul lim
  have fixed : L = a^2 * L := tendsto_nhds_unique shift scaled
  have zero : L = 0 := by
    have h : (1 - a^2) * L = 0 := by linarith
    exact (mul_eq_zero.mp h).resolve_left (sub_pos.mpr ha2).ne'
  rw [zero] at lim
  have habs : Tendsto (fun k => |x k|) atTop (nhds 0) := by
    simpa only [Function.comp_def, V, Real.sqrt_sq_eq_abs, Real.sqrt_zero] using
      (Real.continuous_sqrt.continuousAt.tendsto.comp lim :
        Tendsto (fun k => Real.sqrt (V k)) atTop (nhds (Real.sqrt 0)))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le
    (show Tendsto (fun k => -|x k|) atTop (nhds 0) from by simpa using habs.neg)
    habs (fun k => neg_abs_le (x k)) (fun k => le_abs_self (x k))
