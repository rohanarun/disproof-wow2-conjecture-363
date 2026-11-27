# Disproof of Graffiti.pc / Written on the Wall II Conjecture 363

**Author:** Rohan Arun (Super Powers AI)

*Written on the Wall II* Conjecture 363 (from `Graffiti.pc`) asserts that for every tree $T$ of order $n > 2$,
$\gamma_t(T) \ge \operatorname{iso}\langle S(T) \rangle + \frac{1}{2}\,\overline{\operatorname{dist}}(B(T))$
(and fails for any coefficient $> 1/3$).

On the 27-vertex tree $U_{10}$ ($L = 10$, $n = L + 17 = 27$):
* $\gamma_t(U_{10}) = 9$ (certified by an open packing of size $9$).
* $\operatorname{iso}\langle S(U_{10}) \rangle = 6$ and $\overline{\operatorname{dist}}(B(U_{10})) = \frac{151}{25}$.
* The conjectured lower bound equals $\frac{451}{50} = 9 + \frac{1}{50}$, exceeding $\gamma_t(U_{10}) = 9$ by $\frac{1}{50}$.

```bash
lean Counterexample.lean
python3 verify.py
```
