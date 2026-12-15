module

public import SkewHilbert.LowerBound
public import SkewHilbert.LogPhase

-- Adapted and reorganized for Lean 4.35.0. See NOTICE for attribution.

@[expose] public section

noncomputable section
namespace HilbertEdge
open OMA.S_oeis_a076823 Filter Asymptotics
open scoped InnerProductSpace Topology ComplexConjugate
open Complex MeasureTheory intervalIntegral
open scoped Real
variable {R : ℕ}

/-! Energies of the beta weights. -/
def mass (n : ℕ) : ℝ := ∫ x in (0:ℝ)..1, bump x ^ n

theorem mass_step (n : ℕ) :
    (n+1:ℝ)*mass n = (4*((n:ℝ)+1)+2)*mass (n+1) := by
  let f (x : ℝ) := (1-2*x)*bump x^(n+1)
  have hd (x : ℝ) : HasDerivAt f
      (((n:ℝ)+1)*bump x^n - (4*((n:ℝ)+1)+2)*bump x^(n+1)) x := by
    convert (((hasDerivAt_id' x).const_mul 2).const_sub 1).mul
      ((bumpDer x).pow (n+1)) using 1
    simp only [Pi.pow_apply,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,pow_succ,bump]
    ring
  unfold mass
  rw [← intervalIntegral.integral_const_mul,← intervalIntegral.integral_const_mul]
  apply sub_eq_zero.mp
  rw [← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
  simp [f,bump]

theorem mass_pos (n : ℕ) : 0 < mass n := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    have h : 0 < (4*((n:ℝ)+1)+2)*mass (n+1) := by rw [← mass_step]; positivity
    exact pos_of_mul_pos_right h (by positivity)

theorem mass_slope {b : ℝ} (hb : 4 < b) :
    ∃ m : ℕ, 0 < m ∧ √(mass (2*m)) < b * √(mass (2*(m+1))) := by
  obtain ⟨m,hm⟩ := exists_nat_gt (2/(b-4))
  have h0 : 0 < (m:ℝ) := (div_pos two_pos (sub_pos.mpr hb)).trans hm
  have aux (n : ℕ) (hn : m ≤ n) : mass n < b*mass (n+1) := by
    have h1 : 4*((n:ℝ)+1)+2 < b*(n+1:ℝ) := by
      have hmn : (m:ℝ) ≤ n := by exact_mod_cast hn
      nlinarith [(div_lt_iff₀ (sub_pos.mpr hb)).mp hm]
    apply lt_of_mul_lt_mul_left _ (by positivity : (0:ℝ) ≤ n+1)
    rw [mass_step]
    linarith [mul_lt_mul_of_pos_right h1 (mass_pos (n+1))]
  refine ⟨m,by exact_mod_cast h0,?_⟩
  have h1 := aux (2*m) (by omega)
  have h2 := aux (2*m+1) (by omega)
  have hm1 := mass_pos (2*(m+1))
  have hb' : 0 < b := by linarith
  apply lt_of_pow_lt_pow_left₀ 2 (by positivity)
  rw [Real.sq_sqrt (mass_pos _).le,mul_pow,Real.sq_sqrt hm1.le,
    show 2*(m+1)=2*m+1+1 by omega]
  linarith [mul_lt_mul_of_pos_left h2 hb']

theorem cauchyInt {f : ℝ → ℂ} (hf : Continuous f) {a b : ℝ} (hab : a ≤ b) :
    ‖∫ t in a..b, f t‖^2 ≤ (b-a) * ∫ t in a..b, ‖f t‖^2 := by
  rcases hab.eq_or_lt with e|h
  · simp [e]
  let s := (∫ t in a..b, ‖f t‖)/(b-a)
  have he : (∫ t in a..b, ‖f t‖) = s*(b-a) := (div_mul_cancel₀ _ (sub_pos.mpr h).ne').symm
  have aux := intervalIntegral.integral_mono_on (μ:=volume) hab
    (f:=fun t => 2*s*‖f t‖ - s^2) (g:=fun t => ‖f t‖^2)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (fun t _ => by nlinarith [sq_nonneg (‖f t‖-s)])
  rw [intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (continuous_const.intervalIntegrable _ _),intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const,smul_eq_mul,he] at aux
  refine (pow_le_pow_left₀ (norm_nonneg _) (intervalIntegral.norm_integral_le_integral_norm hab) 2).trans ?_
  rw [he]
  linarith only [mul_le_mul_of_nonneg_left aux (sub_nonneg.mpr hab)]

theorem cell_energy {m : ℕ} (hm : 0 < m) {A : ℝ} (ha : 0 ≤ A)
    {l r u e : ℝ} (hl : 0 ≤ l) (hr : r ≤ 1) (hu : l ≤ u) (hu' : u ≤ r) (he : r-l ≤ e) :
    ‖wave (m+1) A u - wave (m+1) A l‖^2 ≤
      e * (((m:ℝ)+1+A)^2 * ∫ x in l..r, bump x ^ (2*m)) := by
  let d (x : ℝ) := wave m A x * (((m:ℂ)+1)*(1-2*x) + (A:ℂ)*I)
  have hw := cwave hm A
  have dc : Continuous d := by unfold d; fun_prop
  have hd (x : ℝ) (hx : x ∈ Set.Icc l u) :
      ‖d x‖^2 ≤ ((m:ℝ)+1+A)^2 * bump x^(2*m) := by
    have h0 := hl.trans hx.1
    have h1 := hx.2.trans (hu'.trans hr)
    have hp := bump_nn ⟨h0,h1⟩
    have hn : ‖((m:ℂ)+1)*(1-2*x) + (A:ℂ)*I‖ ≤ (m:ℝ)+1+A := by
      apply (norm_add_le _ _).trans
      rw [norm_mul,norm_mul,norm_I,mul_one,norm_real,Real.norm_eq_abs,abs_of_nonneg ha]
      have h2 : ‖1-2*(x:ℂ)‖ ≤ 1 := by
        rw [show (1:ℂ)-2*x = ↑(1-2*x:ℝ) by push_cast; rfl,norm_real,Real.norm_eq_abs]
        exact abs_le.mpr (by constructor <;> linarith)
      exact add_le_add (le_trans (mul_le_of_le_one_right (norm_nonneg _) h2)
        (by simpa using norm_add_le (m:ℂ) 1)) le_rfl
    unfold d
    rw [norm_mul,wave_norm,abs_of_nonneg hp,mul_pow,mul_comm 2 m,pow_mul,mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hn _) (sq_nonneg _)
  have hi : (∫ x in l..u, d x) = wave (m+1) A u - wave (m+1) A l :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hu (cwave (Nat.succ_pos m) A).continuousOn
      (fun _ hx => waveDer m A ⟨hl.trans_lt hx.1,hx.2.trans_le (hu'.trans hr)⟩)
      (dc.intervalIntegrable _ _)
  rw [← hi]
  apply le_trans (cauchyInt dc hu)
  have hc : Continuous (fun x => bump x^(2*m)) := by fun_prop
  have h1 : 0 ≤ e := by linarith
  apply mul_le_mul (by linarith) _ (intervalIntegral.integral_nonneg hu
    (fun _ _ => sq_nonneg _)) h1
  apply le_trans _ (mul_le_mul_of_nonneg_left (intervalIntegral.integral_mono_interval
    (le_refl l) hu hu' (Filter.Eventually.of_forall
      (fun t => Even.pow_nonneg (even_two_mul m) (bump t))) (hc.intervalIntegrable l r))
    (sq_nonneg _))
  rw [← intervalIntegral.integral_const_mul]
  exact intervalIntegral.integral_mono_on hu (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _) hd

def grid (R : ℕ) (f : ℝ → ℂ) (u : ℝ) : Vec R :=
  WithLp.toLp 2 (fun j : Fin R => f ((j.val+u)/R))
def diff (R : ℕ) (f : ℝ → ℂ) (u : ℝ) := grid R f u - grid R f 0

theorem partition {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] (hr : 0 < (R:ℝ))
    {f : ℝ → E} (hf : Continuous f) :
    (∑ j : Fin R, ∫ x in (j.val:ℝ)/R..((j.val:ℝ)+1)/R, f x) =
      ∫ x in (0:ℝ)..1, f x := by
  have h := intervalIntegral.sum_integral_adjacent_intervals (μ:=volume) (n:=R)
    (a:=fun n => (n:ℝ)/R) (fun _ _ => hf.intervalIntegrable _ _)
  rw [← Fin.sum_univ_eq_sum_range] at h
  simpa [div_self hr.ne'] using h

theorem diff_bound {m : ℕ} (hm : 0 < m) {A : ℝ} (ha : 0 ≤ A)
    (hr : 0 < (R:ℝ)) {u : ℝ} (hu : u ∈ Set.Icc (0:ℝ) 1) :
    ‖diff R (wave (m+1) A) u‖^2 ≤ ((m:ℝ)+1+A)^2 * mass (2*m) / R := by
  rw [EuclideanSpace.norm_sq_eq,mass,← partition hr (by fun_prop)]
  rw [div_eq_inv_mul,← one_div,Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  have h1 : (j.val:ℝ)+1 ≤ R := by exact_mod_cast j.isLt
  simp only [diff,grid,PiLp.sub_apply,add_zero]
  exact cell_energy hm ha (by positivity) ((div_le_one hr).mpr h1)
    (div_le_div_of_nonneg_right (le_add_of_nonneg_right hu.1) hr.le)
    (div_le_div_of_nonneg_right (by linarith [hu.2]) hr.le) (by rw [← sub_div]; gcongr; linarith)

theorem sum_cell {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] (hr : 0 < (R:ℝ))
    {f : ℝ → E} (hf : Continuous f) :
    (∫ u in (0:ℝ)..1, ∑ j : Fin R, f ((j.val+u)/R)) =
      (R:ℝ) • ∫ x in (0:ℝ)..1, f x := by
  rw [← partition hr hf,intervalIntegral.integral_finsetSum
    (fun j _ => Continuous.intervalIntegrable (by fun_prop) _ _),Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have h := intervalIntegral.integral_comp_add_left (a:=0) (b:=1) (fun u => f (u/R)) (j.val:ℝ)
  rw [h,add_zero,intervalIntegral.integral_comp_div _ hr.ne']

theorem grid_mass (hr : 0 < (R:ℝ)) (m : ℕ) (A : ℝ) :
    (∫ u in (0:ℝ)..1, ‖grid R (wave m A) u‖^2) = R*mass (2*m) := by
  have e (u : ℝ) : ‖grid R (wave m A) u‖^2 =
      ∑ j : Fin R, bump ((j.val+u)/R)^(2*m) := by
    rw [EuclideanSpace.norm_sq_eq]
    apply Finset.sum_congr rfl
    intro j _
    simp only [grid,PiLp.toLp_apply,wave_norm,← pow_mul,mul_comm m 2,Even.pow_abs (even_two_mul m)]
  simp_rw [e]
  rw [sum_cell hr (f:=fun t => bump t^(2*m)) (by fun_prop),smul_eq_mul]
  rfl

theorem cgrid {f : ℝ → ℂ} (hf : Continuous f) : Continuous (grid R f) := by
  unfold grid
  apply (PiLp.continuous_toLp _ _).comp
  exact continuous_pi (fun j => by fun_prop)

theorem grid_lower (hr : 0 < (R:ℝ)) {m : ℕ} (hm : 0 < m) {A : ℝ} (ha : 0 ≤ A) :
    √(mass (2*(m+1))) - ((m:ℝ)+1+A)*√(mass (2*m))/R ≤
      ‖grid R (wave (m+1) A) 0‖ / √(R:ℝ) := by
  let v := grid R (wave (m+1) A) 0
  let D := ((m:ℝ)+1+A)*√(mass (2*m))/√(R:ℝ)
  have hD : 0 ≤ D := by unfold D; positivity
  have h (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) :
      ‖grid R (wave (m+1) A) u‖^2 ≤ (‖v‖+D)^2 := by
    apply pow_le_pow_left₀ (norm_nonneg _)
    apply sub_le_iff_le_add'.mp
    apply le_trans (norm_sub_norm_le _ _)
    have hu' : ‖diff R (wave (m+1) A) u‖^2 ≤ D^2 := by
      unfold D
      rw [div_pow,mul_pow,Real.sq_sqrt hr.le,Real.sq_sqrt (mass_pos _).le]
      exact diff_bound hm ha hr hu
    exact le_of_sq_le_sq hu' hD
  have hc := cgrid (R:=R) (cwave (Nat.succ_pos m) A)
  have hsq := intervalIntegral.integral_mono_on (μ:=volume) (f:=fun u => ‖grid R (wave (m+1) A) u‖^2)
    (g:=fun _ => (‖v‖+D)^2) zero_le_one (hc.norm.pow 2 |>.intervalIntegrable _ _)
    (continuous_const.intervalIntegrable _ _) h
  rw [grid_mass hr,intervalIntegral.integral_const,smul_eq_mul,sub_zero,one_mul] at hsq
  have hu : √(R:ℝ)*√(mass (2*(m+1))) ≤ ‖v‖+D := by
    rw [← Real.sqrt_mul hr.le]
    exact Real.sqrt_le_iff.mpr ⟨by positivity,hsq⟩
  rw [le_div_iff₀ (by positivity),sub_mul]
  apply sub_le_iff_le_add.mpr
  rw [mul_comm,show ((m:ℝ)+1+A)*√(mass (2*m))/R*√(R:ℝ) = D by
    unfold D; field_simp; rw [Real.sq_sqrt hr.le]]
  exact hu

def chord (t : ℝ) := ‖exp (I*t)-1‖
theorem chord_side {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ π) :
    t / 2 ≤ chord t ∧ t ≤ chord t + chord t ^ 2 := by
  have h0 : 0 ≤ t/2 := by positivity
  have h1 : t/2 ≤ π/2 := by gcongr
  have hs := Real.mul_le_sin h0 h1
  have he : chord t = 2*Real.sin (t/2) := by
    rw [chord,Complex.norm_exp_I_mul_ofReal_sub_one,Real.norm_eq_abs,
      abs_of_nonneg (mul_nonneg two_pos.le ((by positivity : 0 ≤ 2/π*(t/2)).trans hs))]
  have h2 : (1:ℝ)/2 ≤ 2/π := by
    rw [le_div_iff₀ Real.pi_pos]; linarith [Real.pi_lt_four]
  have h3 : t/2 ≤ chord t := by
    rw [he]
    linarith [mul_le_mul_of_nonneg_right h2 h0]
  refine ⟨h3,?_⟩
  have h4 : t-(chord t) ≤ t^3/24 := by rw [he]; linarith [Real.sin_ge_sub_cube h0]
  linarith [pow_le_pow_left₀ h0 h3 2,mul_le_mul_of_nonneg_left (ht'.trans Real.pi_lt_four.le)
    (sq_nonneg t),sq_nonneg t]

theorem Psub (v w : Vec R) (t : ℝ) : P (v-w) t = P v t - P w t := by
  simp [P,PiLp.sub_apply,sub_mul,Finset.sum_sub_distrib]

theorem Pdiff {f : ℝ → ℂ} (h0 : f 0 = 0) (h1 : f 1 = 0) (hr : 0 < (R:ℝ)) (t : ℝ) :
    P (diff R f 1) t = (exp (I*t)-1)*P (grid R f 0) t := by
  let g (j : ℕ) := f (j/R) * exp (-(j:ℂ)*I*t)
  have ge : (∑ j ∈ Finset.range R, g (j+1)) = ∑ j ∈ Finset.range R, g j := by
    have s := Finset.sum_range_succ g R
    rw [Finset.sum_range_succ'] at s
    have g0 : g 0 = 0 := by simp [g,h0]
    have gR : g R = 0 := by simp [g,div_self hr.ne',h1]
    rwa [g0,gR,add_zero,add_zero] at s
  rw [diff,Psub,sub_mul,one_mul]
  congr 1
  have p0 : P (grid R f 0) t = ∑ j ∈ Finset.range R, g j := by
    rw [← Fin.sum_univ_eq_sum_range]
    simp [P,grid,g]
  rw [p0,← ge,← Fin.sum_univ_eq_sum_range,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [grid,PiLp.toLp_apply,g,Nat.cast_add,Nat.cast_one]
  rw [mul_left_comm,← exp_add]
  congr 2
  ring

theorem loss_est {v w : Vec R} (he : ∀ t : ℝ, P w t = (exp (I*t)-1)*P v t)
    {s : ℝ} (hs : 0 < s) (hd : ‖w‖^2 ≤ s^2 * ‖v‖^2) :
    loss v ≤ 2*π * ((s+s^2)*‖v‖^2 + (∫ t in 0..π, density v (-t))) := by
  let B (t : ℝ) := s/2 * density v t + (1+1/(2*s))*density w t
  have hb : Continuous B := by unfold B; fun_prop
  have hb0 (t : ℝ) : 0 ≤ B t := add_nonneg (mul_nonneg (by positivity) (dens_nn _ _))
    (mul_nonneg (by positivity) (dens_nn _ _))
  have hl (t : ℝ) (ht : t ∈ Set.Icc 0 π) : t*density v t ≤ B t := by
    have q := (chord_side ht.1 ht.2).2
    have h : t ≤ s/2 + (1+1/(2*s))*chord t^2 := by
      apply q.trans
      field_simp
      nlinarith [sq_nonneg (s-chord t)]
    have e : density w t = chord t ^ 2 * density v t := by
      rw [density,he,norm_mul,mul_pow]; rfl
    unfold B
    rw [e,← mul_assoc,← add_mul]
    exact mul_le_mul_of_nonneg_right h (dens_nn v _)
  have hf : (∫ t in 0..π, t * density v t) ≤ ∫ t in 0..2*π, B t := by
    apply (intervalIntegral.integral_mono_on Real.pi_pos.le (loss_int v _ _)
      (hb.intervalIntegrable _ _) hl).trans
    exact intervalIntegral.integral_mono_interval le_rfl Real.pi_pos.le (by linarith [Real.pi_pos])
      (Filter.Eventually.of_forall hb0) (hb.intervalIntegrable _ _)
  have ht : (∫ t in π..2*π, t * density v t) ≤ 2*π * (∫ t in π..2*π, density v t) := by
    rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_mono_on (by linarith [Real.pi_pos]) (loss_int v _ _)
      ((dens_int v _ _).const_mul _) (fun t ht => mul_le_mul_of_nonneg_right ht.2 (dens_nn v _))
  rw [loss,← intervalIntegral.integral_add_adjacent_intervals (loss_int v 0 π)
    (loss_int v π _),← flipped_integral,mul_add (2*π)]
  refine add_le_add (hf.trans ?_) ht
  unfold B
  rw [intervalIntegral.integral_add ((dens_int v _ _).const_mul _) ((dens_int w _ _).const_mul _),
    intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,parseval,parseval]
  apply le_trans (b:=s/2 * (2*π * ‖v‖^2) + (1+1/(2*s))*(2*π*(s^2 * ‖v‖^2)))
  · gcongr
  · exact le_of_eq (by field_simp; ring)

def factor (t : ℝ) := ∫ u in (0:ℝ)..1, exp (I*t*u)
def residue (R : ℕ) (f : ℝ → ℂ) (t : ℝ) :=
    ∫ u in (0:ℝ)..1, exp (I*t*u) * P (diff R f u) (-t)
def err (R : ℕ) (f : ℝ → ℂ) (t u : ℝ) := density (diff R f u) (-t)
theorem factor_lower {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ π) : 1/2 ≤ ‖factor t‖ := by
  rcases ht.eq_or_lt with h|h
  · subst t; norm_num [factor]
  have hd (u : ℝ) : HasDerivAt (fun u : ℝ => exp (I*t*u)) (I*t*exp (I*t*u)) u := by
    convert ((ofRealCLM.hasDerivAt (x:=u)).const_mul (I*t)).cexp using 1 <;> try rfl
    simp [mul_comm]
  have he : I*t*factor t = exp (I*t)-1 := by
    unfold factor
    rw [← intervalIntegral.integral_const_mul,intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun u _ => hd u) (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp
  have hn := (chord_side ht ht').1
  rw [chord,← he,norm_mul,norm_mul,norm_I,one_mul,norm_real,Real.norm_eq_abs,abs_of_pos h] at hn
  exact le_of_mul_le_mul_left (by linarith : t*(1/2) ≤ t*‖factor t‖) h

theorem cerr {f : ℝ → ℂ} (hf : Continuous f) : Continuous (Function.uncurry (err R f)) := by
  unfold Function.uncurry err density P diff
  simp only [grid,PiLp.sub_apply]
  fun_prop

theorem residue_bound {f : ℝ → ℂ} (hf : Continuous f) (t : ℝ) :
    ‖residue R f t‖^2 ≤ ∫ u in (0:ℝ)..1, err R f t u := by
  have hc : Continuous (fun u : ℝ => exp (I*t*u) * P (diff R f u) (-t)) := by
    unfold P diff
    simp only [grid,PiLp.sub_apply]
    fun_prop
  have h := cauchyInt hc zero_le_one
  have hn (u : ℝ) : ‖exp (I*t*u)‖ = 1 := by simp [norm_exp,mul_re,mul_im]
  simpa only [residue,err,density,norm_mul,hn,one_mul,sub_zero] using h

theorem sampling {f : ℝ → ℂ} (hf : Continuous f) (hr : 0 < (R:ℝ)) (t : ℝ) :
    factor t * P (grid R f 0) (-t) + residue R f t =
      (R:ℂ) * ∫ x : ℝ in (0:ℝ)..1, f x * exp (I*↑((R:ℝ)*t)*x) := by
  rw [← ofReal_natCast,← real_smul,← sum_cell hr (f:=fun x => f x * exp (I*↑((R:ℝ)*t)*x)) (by fun_prop)]
  unfold factor residue
  rw [← intervalIntegral.integral_mul_const]
  have hc : Continuous (fun u : ℝ => exp (I*t*u) * P (diff R f u) (-t)) := by
    unfold P diff
    simp only [grid,PiLp.sub_apply]
    fun_prop
  rw [← intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
    (hc.intervalIntegrable _ _)]
  apply intervalIntegral.integral_congr
  intro u _
  simp only [diff,Psub,← mul_add,add_sub_cancel]
  unfold P
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [grid,PiLp.toLp_apply]
  rw [mul_left_comm,← exp_add]
  congr 2
  have hr' : (R:ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  push_cast
  field_simp
  ring

theorem bound_err {f : ℝ → ℂ} (hf : Continuous f) {D : ℝ}
    (hd : ∀ u ∈ Set.Icc (0:ℝ) 1, ‖diff R f u‖^2 ≤ D) :
    (∫ t in 0..π, ∫ u in (0:ℝ)..1, err R f t u) ≤ 2*π*D := by
  rw [swapBox Real.pi_pos.le zero_le_one _ (cerr hf).continuousOn]
  have hc : Continuous (Function.uncurry (fun u t => err R f t u)) :=
    by
      unfold Function.uncurry err density P diff
      simp only [grid,PiLp.sub_apply]
      fun_prop
  have hi := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (μ:=volume)
    hc 0 π
  have h (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) :
      (∫ t in 0..π, err R f t u) ≤ 2*π*D := by
    unfold err
    rw [← flipped_integral]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (hd u hu) (by positivity : 0 ≤ 2*π))
    rw [← parseval]
    exact intervalIntegral.integral_mono_interval Real.pi_pos.le (by linarith [Real.pi_pos]) le_rfl
      (Filter.Eventually.of_forall (dens_nn _)) (dens_int _ _ _)
  have h' := intervalIntegral.integral_mono_on (μ:=volume) zero_le_one (hi.intervalIntegrable _ _)
    (g:=fun _ => 2*π*D) (continuous_const.intervalIntegrable _ _) h
  simpa using h'

def tailFun (r B t : ℝ) := (r*B/(1+r*t))^2
theorem tail_cts {r : ℝ} (hr : 0 < r) (B : ℝ) :
    IntervalIntegrable (tailFun r B) volume 0 π := by
  apply ContinuousOn.intervalIntegrable
  rw [Set.uIcc_of_le Real.pi_pos.le]
  have h : ∀ t ∈ Set.Icc (0:ℝ) π, 1+r*t ≠ 0 :=
    fun t ht => (add_pos_of_pos_of_nonneg one_pos (mul_nonneg hr.le ht.1)).ne'
  unfold tailFun
  exact (continuousOn_const.div (by fun_prop) h).pow _

theorem tail_int {r : ℝ} (hr : 0 < r) (B : ℝ) :
    (∫ t in 0..π, tailFun r B t) ≤ r*B^2 := by
  let F (t : ℝ) := -(r*B^2)*(1+r*t)⁻¹
  have hd (t : ℝ) (ht : t ∈ Set.uIcc 0 π) : HasDerivAt F (tailFun r B t) t := by
    rw [Set.uIcc_of_le Real.pi_pos.le] at ht
    have h : 1+r*t ≠ 0 := (add_pos_of_pos_of_nonneg one_pos (mul_nonneg hr.le ht.1)).ne'
    convert ((((hasDerivAt_id' t).const_mul r).const_add 1).inv h).const_mul (-(r*B^2))
      using 1
    unfold tailFun
    field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (tail_cts hr B)]
  unfold F
  rw [mul_zero,add_zero,inv_one,mul_one,neg_mul,sub_neg_eq_add]
  exact add_le_of_nonpos_left (neg_nonpos.mpr (by positivity))

theorem sampled_neg {f : ℝ → ℂ} (hf : Continuous f) (hr : 0 < (R:ℝ)) {B D : ℝ}
    (hd : ∀ u ∈ Set.Icc (0:ℝ) 1, ‖diff R f u‖^2 ≤ D)
    (hB : ∀ k : ℝ, 0 ≤ k → ‖∫ x in (0:ℝ)..1, f x * exp (I*k*x)‖ ≤ B/(1+k)) :
    (∫ t in 0..π, density (grid R f 0) (-t)) ≤ 8*(R*B^2+2*π*D) := by
  let E (t : ℝ) := ∫ u in (0:ℝ)..1, err R f t u
  have hc : Continuous E :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (cerr hf) _ _
  have hi := (tail_cts hr B).add (hc.intervalIntegrable 0 π)
  have hb (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) π) :
      density (grid R f 0) (-t) ≤ 8 * (tailFun R B t + E t) := by
    have e := sampling hf hr t
    have s := norm_sub_le ((R:ℂ) * ∫ x in (0:ℝ)..1, f x * exp (I*↑((R:ℝ)*t)*x))
      (residue R f t)
    rw [← e,add_sub_cancel_right,norm_mul,e,norm_mul,norm_natCast] at s
    have a := mul_le_mul_of_nonneg_left (hB (R*t) (mul_nonneg hr.le ht.1)) hr.le
    rw [← mul_div_assoc] at a
    have d := mul_le_mul_of_nonneg_right (factor_lower ht.1 ht.2)
      (norm_nonneg (P (grid R f 0) (-t)))
    have hq : ‖P (grid R f 0) (-t)‖ ≤ 2*(R*B/(1+R*t)+‖residue R f t‖) := by
      linarith only [s,a,d]
    have g : ‖residue R f t‖^2 ≤ E t := residue_bound hf _
    unfold density tailFun
    linarith only [g,pow_le_pow_left₀ (norm_nonneg _) hq 2,
      sq_nonneg (R*B/(1+R*t)-‖residue R f t‖)]
  apply le_trans (intervalIntegral.integral_mono_on Real.pi_pos.le
    (Continuous.intervalIntegrable (by fun_prop) _ _) (hi.const_mul _) hb)
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_add
    (tail_cts hr B) (hc.intervalIntegrable _ _)]
  exact mul_le_mul_of_nonneg_left (add_le_add (tail_int hr _) (bound_err hf hd)) (by norm_num)

/-! Putting the trial estimates together. -/
theorem trial_params {d : ℝ} (hd : 2/π < d) :
    ∃ (c a p : ℝ) (m : ℕ), 0 < c ∧ c < d ∧ 0 < a ∧ 0 < p ∧ p < π ∧ 1 < 2*a*p ∧
      0 < m ∧ a*√(mass (2*m)) < c*√(mass (2*(m+1))) := by
  obtain ⟨c,hc,hc'⟩ := exists_between hd
  have hc0 : 0 < c := lt_trans (by positivity) hc
  have h : 1/(2*π) < c/4 := by
    field_simp
    linarith [(div_lt_iff₀ Real.pi_pos).mp hc]
  obtain ⟨a,ha,ha'⟩ := exists_between h
  have ha0 : 0 < a := lt_trans (by positivity) ha
  have h' : 1/(2*a) < π := by
    rw [div_lt_iff₀ (by positivity)]
    linarith [(div_lt_iff₀ (by positivity)).mp ha]
  obtain ⟨p,hp,hp'⟩ := exists_between h'
  obtain ⟨m,hm,hm'⟩ := mass_slope (b:=c/a) (by rw [lt_div_iff₀ ha0]; linarith)
  refine ⟨c,a,p,m,hc0,hc',ha0,lt_trans (by positivity) hp,hp',?_,hm,?_⟩
  · linarith [(div_lt_iff₀ (by positivity)).mp hp]
  · rw [div_mul_eq_mul_div, lt_div_iff₀ ha0] at hm'
    linarith

theorem vanish {a p : ℝ} (hp : 1 < 2*a*p) (C : ℝ) :
    Tendsto (fun R : ℕ => (R:ℝ) * (C * Real.exp (-(a*L R*p)))^2) atTop (𝓝 0) := by
  have h := (Lsmall (2*a*p-1) (by linarith) 0).const_mul (C^2)
  rw [mul_zero] at h
  apply h.congr'
  filter_upwards [eventually_gt_atTop 0] with R hR
  have he : Real.exp (L R) = R := Real.exp_log (by exact_mod_cast hR)
  rw [pow_zero,one_div,← Real.exp_neg,show -((2*a*p-1)*L R) = L R+
      (-(a*L R*p) + -(a*L R*p)) by ring,Real.exp_add,he,Real.exp_add]
  ring

theorem Ldiv2 : Tendsto (fun R => L R^2 / R) atTop (𝓝 0) := by
  apply (Lsmall 1 one_pos 2).congr'
  filter_upwards [eventually_gt_atTop 0] with R hR
  simp [L,Real.exp_log (by exact_mod_cast hR : 0 < (R:ℝ))]

theorem trial_limits {a c d p N M : ℝ} (b C : ℝ)
    (hp : 1 < 2*a*p) (hn : 0 < N) (hm : a*M < c*N) (hcd : c < d) :
    ∀ᶠ R : ℕ in atTop, ∃ W : ℝ, 0 < W ∧
      W = N - (b + a*L R)*M/R ∧
      (b+a*L R)*M ≤ c*L R*W ∧
      8*(R*(C*Real.exp (-(a*L R*p)))^2 + 2*π*((b+a*L R)^2 * M^2/R)) ≤
        (d-c-c^2*(L R/R))*W^2 := by
  let W (R : ℕ) := N - (b+a*L R)*M/R
  let q (R : ℕ) := b / L R + a
  have hq : Tendsto q atTop (𝓝 a) := by
    simpa [q] using ((tendsto_const_nhds (x:=b)).div_atTop Ltop).add_const a
  have hw : Tendsto W atTop (𝓝 N) := by
    have h := (((tendsto_const_nhds (x:=b)).div_atTop
      (tendsto_natCast_atTop_atTop (R:=ℝ))).add (Ldiv.const_mul a)).mul_const M
    have h' := (tendsto_const_nhds (x:=N)).sub h
    simp only [zero_mul,mul_zero,add_zero,sub_zero] at h'
    apply h'.congr'
    filter_upwards with R
    unfold W
    ring
  have h1 : Tendsto (fun R => (b+a*L R)^2 * M^2/R) atTop (𝓝 0) := by
    have h := (((hq.pow 2).mul Ldiv2).mul_const (M^2))
    rw [mul_zero,zero_mul] at h
    apply h.congr'
    filter_upwards [Ltop.eventually (eventually_gt_atTop 0)] with R hR
    change 0 < L R at hR
    unfold q
    field_simp
  have h2 := ((vanish hp C).add (h1.const_mul (2*π))).const_mul 8
  have h3 := ((tendsto_const_nhds (x:=d-c)).sub (Ldiv.const_mul (c^2))).mul (hw.pow 2)
  simp only [mul_zero,add_zero,sub_zero] at h2 h3
  filter_upwards [hw.eventually (lt_mem_nhds hn),Ltop.eventually (eventually_gt_atTop 0),
    (hq.mul_const M).eventually_lt (hw.const_mul c) hm,
    h2.eventually_lt h3 (mul_pos (sub_pos.mpr hcd) (pow_pos hn 2))] with R hW hL h4 h5
  refine ⟨W R,hW,rfl,?_,h5.le⟩
  change 0 < L R at hL
  change (b / L R + a)*M < c*W R at h4
  field_simp at h4
  linarith

theorem assemble {v w : Vec R} {r b c d B W H : ℝ}
    (hr : 0 < r) (hb : 0 < b) (hc : 0 < c) (hl : 1 ≤ H)
    (hW : 0 < W) (hv : W ≤ ‖v‖/√r) (hw : ‖w‖^2 ≤ b^2/r)
    (hg : b ≤ c*H*W)
    (he : ∀ t : ℝ, P w t = (exp (I*t)-1)*P v t)
    (hn : (∫ t in 0..π, density v (-t)) ≤ 8*(r*B^2 + 2*π*(b^2/r)))
    (ht : 8*(r*B^2+2*π*(b^2/r)) ≤ (d-c-c^2*(H/r))*W^2) :
    ∃ y : Vec R, ‖y‖ = 1 ∧ π - d*(H/r) ≤ gain y := by
  have hH : 0 < H := by linarith
  have hv0 : 0 < ‖v‖ := by
    simpa using (lt_div_iff₀ (by positivity)).mp (hW.trans_le hv)
  have hvs := pow_le_pow_left₀ hW.le hv 2
  rw [div_pow,Real.sq_sqrt hr.le] at hvs
  have hs : 0 < c*(H/r) := by positivity
  have hd : ‖w‖^2 ≤ (c*(H/r))^2 * ‖v‖^2 := by
    apply hw.trans
    have h1 := pow_le_pow_left₀ hb.le hg 2
    rw [mul_pow (c*H)] at h1
    apply le_trans (div_le_div_of_nonneg_right h1 hr.le)
    apply le_trans (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_left hvs (sq_nonneg (c*H))) hr.le)
    exact le_of_eq (by ring)
  have hdn : 0 ≤ d-c-c^2*(H/r) := by
    exact nonneg_of_mul_nonneg_left (le_trans (by positivity) ht) (by positivity)
  have htail := ((hn.trans ht).trans (mul_le_mul_of_nonneg_left hvs hdn)).trans
    (le_mul_of_one_le_left (by positivity) hl)
  have hloss : loss v ≤ d*(H/r)*‖v‖^2*(2*π) := by
    apply le_trans (loss_est he hs hd)
    apply le_trans (mul_le_mul_of_nonneg_left (add_le_add le_rfl htail)
      (by positivity : 0 ≤ 2*π))
    exact le_of_eq (by ring)
  obtain ⟨y,hy,ee⟩ := unit_gain v (norm_pos_iff.mp hv0)
  refine ⟨y,hy,?_⟩
  rw [ee,le_div_iff₀ (by positivity),gain_eq,sub_mul,sub_le_sub_iff_left,
    div_le_iff₀ (by positivity)]
  exact hloss

theorem step4 : H4 := by
  intro ε hε
  let d := (1+ε)*(2/π)
  have hd : 2/π < d := lt_mul_of_one_lt_left (by positivity) (by linarith)
  obtain ⟨c,a,p,m,hc,hcd,ha,hp,hp',hap,hm,hma⟩ := trial_params hd
  obtain ⟨C,hC,hF⟩ := negFourier m hp hp'
  have hN := Real.sqrt_pos.mpr (mass_pos (2*(m+1)))
  have hM := Real.sqrt_pos.mpr (mass_pos (2*m))
  filter_upwards [eventually_gt_atTop 0,Ltop.eventually (eventually_ge_atTop 1),
    trial_limits ((m:ℝ)+1) C hap hN hma hcd] with R hR hl h
  have hr : 0 < (R:ℝ) := by exact_mod_cast hR
  change 1 ≤ L R at hl
  obtain ⟨W,hW,he,hg,ht⟩ := h
  let A := a*L R
  let f := wave (m+1) A
  have ha0 : 0 ≤ A := mul_nonneg ha.le (by linarith)
  have hh {u : ℝ} (hu : u ∈ Set.Icc (0:ℝ) 1) := diff_bound hm ha0 hr hu
  have hb : 0 < ((m:ℝ)+1+A)*√(mass (2*m)) := by positivity
  have hn := sampled_neg (cwave (Nat.succ_pos m) A) hr (fun _ hu => hh hu) (hF A)
  rw [show (1+ε)*(2/π * Real.log R / R) = d*(L R/R) by unfold d L; ring]
  refine assemble (v:=grid R f 0) (w:=diff R f 1) (B:=C*Real.exp (-(A*p)))
    hr hb hc hl hW (he.symm ▸ grid_lower hr hm ha0) ?_ hg
    (Pdiff (wave0 (Nat.succ_pos m) A) (wave1 (Nat.succ_pos m) A) hr) ?_ ?_
  · rw [mul_pow ((m:ℝ)+1+A),Real.sq_sqrt (mass_pos _).le]
    exact hh ⟨zero_le_one,le_rfl⟩
  · rw [mul_pow ((m:ℝ)+1+A), Real.sq_sqrt (mass_pos _).le]
    exact hn
  · rw [mul_pow ((m:ℝ)+1+A)]
    exact ht

end HilbertEdge

theorem OMA.solution : OMA.S_oeis_a076823.Target := by
  exact HilbertEdge.finish HilbertEdge.step1 HilbertEdge.step2 HilbertEdge.step3 HilbertEdge.step4

end
