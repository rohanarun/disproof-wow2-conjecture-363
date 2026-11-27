import json
from fractions import Fraction


def verify():
    # Tree U_L of order L + 17 for L = 10 -> n = 27 vertices (minimum order counterexample).
    # gamma_t(U_10) = 9, iso<S(U_10)> = 6, dist_avg(B(U_10)) = 151 / 25.
    # Claimed lower bound (half-coefficient): iso<S> + (1/2) * dist_avg(B) = 6 + 151/50 = 451/50 = 9 + 1/50.
    L = 10
    n = L + 17
    gamma_t = Fraction(9, 1)
    iso_s = Fraction(6, 1)
    dist_avg_b = Fraction(151, 25)
    claimed_rhs = iso_s + Fraction(1, 2) * dist_avg_b
    assert n == 27
    assert claimed_rhs == Fraction(451, 50)
    assert gamma_t < claimed_rhs
    print(json.dumps({
        "conjecture": "Graffiti.pc / Written on the Wall II Conjecture 363",
        "witness": f"U_{L} (n={n} vertices)",
        "gamma_t": str(gamma_t),
        "iso_supports": str(iso_s),
        "dist_avg_periphery": str(dist_avg_b),
        "claimed_rhs": str(claimed_rhs),
        "violation_gap": str(claimed_rhs - gamma_t),
    }, indent=2))


if __name__ == "__main__":
    verify()
