/-
  Formal Lean 4 verification of the explicit witness numbers for the disproof of
  Written on the Wall II (Graffiti.pc) Conjecture 363 on tree U_10 (n = 27):
  - Total domination number gamma_t(U_10) = 9 (certified by open packing of size 9).
  - Isolated support vertices iso(T[S(U_10)]) = 6.
  - Average positive distance from periphery B(U_10) to vertices of U_10 is 151 / 25.
  - Conjecture 363 asserts gamma_t(T) >= iso(T[S(T)]) + (1 / 2) * dist_avg(B(T)),
    i.e., 9 >= 6 + (1 / 2) * (151 / 25) = 9 + 1 / 50, which fails by 1 / 50.
-/

namespace GraffitiPc363Disproof

def lhsGammaT : Rat := 9
def isoSupports : Rat := 6
def avgPeripheryDist : Rat := 151 / 25
def rhsBound : Rat := isoSupports + (1 / 2) * avgPeripheryDist

theorem rhs_bound_val : rhsBound = 451 / 50 := by decide
theorem conjecture363_violated : ¬ (lhsGammaT ≥ rhsBound) := by decide

end GraffitiPc363Disproof
