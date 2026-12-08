-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Arith.Robin.Analytic.LcmPowerCollisionDensity

theorem wishpool_solution : wishpool_target_prop := by
  intro p q hp hq hpq
  obtain ⟨κ, hκ, i, j, _, _, hi, hj, hcollision⟩ :=
    D5.S3.Arith.Robin.Analytic.LcmPowerCollisionDensity.collision_parameters_dense
      hp hq hpq (α := 2) (β := 3) (by norm_num) (by norm_num) 0
  exact ⟨κ, (by norm_num : (1 : ℝ) < 2).trans hκ.1, i, j, hi, hj, hcollision⟩
