/-
  Formal Lean 4 verification of the rational inequality refuting
  Written on the Wall II (Graffiti.pc) Conjecture 363 on tree U_10 (n = 27):
  - gamma_t(U_10) = 9, iso<S(U_10)> = 6, dist_avg(B(U_10)) = 151 / 25.
  - Clearing denominators by 50: 9 * 50 = 450 vs. 6 * 50 + 151 = 451, so 450 < 451.
-/

namespace GraffitiPc363Disproof

def lhsNum50 : Nat := 9 * 50
def rhsNum50 : Nat := 6 * 50 + 151

theorem rhs_num50_val : rhsNum50 = 451 := by decide
theorem conjecture363_violated : ¬ (lhsNum50 ≥ rhsNum50) := by decide

end GraffitiPc363Disproof
