import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  let A : PowerSeries ℤ := PowerSeries.X + PowerSeries.X ^ 2
  have hconst : PowerSeries.constantCoeff A = 0 := by
    simp [A]
  have hcoeff1 : PowerSeries.coeff 1 A = 1 := by
    simp [A, PowerSeries.coeff_X, PowerSeries.coeff_X_pow]
  have hhas : PowerSeries.HasSubst A :=
    PowerSeries.HasSubst.of_constantCoeff_zero hconst
  have hsubst : PowerSeries.subst A (A - PowerSeries.X) = A ^ 2 := by
    have hsub : A - PowerSeries.X = PowerSeries.X ^ 2 := by
      simp [A]
    rw [hsub, PowerSeries.subst_pow hhas, PowerSeries.subst_X hhas]
  obtain ⟨start, length, sign, -, hle, hlt, -, -, hpos, -, -⟩ :=
    h A hconst hcoeff1 hsubst 8 (by norm_num)
  have h8 := hpos 8 hle hlt
  have hcoeff8 : PowerSeries.coeff 8 A = 0 := by
    simp [A, PowerSeries.coeff_X, PowerSeries.coeff_X_pow]
  rw [hcoeff8, mul_zero] at h8
  exact lt_irrefl 0 h8
