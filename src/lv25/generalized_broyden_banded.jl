# Generalized Broyden banded function: V-1064 Problem 6, test25.for NEXT = 6.

function lv25_generalized_broyden_banded_model end
function lv25_generalized_broyden_banded_recipe end
function lv25_generalized_broyden_banded_args end
# The size the reference uses for a requested N (TIUS25).
lv25_generalized_broyden_banded_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_broyden_banded_round(N) = (N = max(N, 7); N)
const lv25_generalized_broyden_banded_p = 7.0 / 3.0
# Residual j over the band i = j-lo, …, j+hi, i ≠ j; lo = min(5, j-1) and
# hi = min(1, N-j), literal integers at each call site.
@inline function lv25_generalized_broyden_banded_residual(x, j, lo, hi)
    a = (2 + 5 * x[j]^2) * x[j] + 1
    for d in -lo:hi
        d == 0 && continue
        a = a + x[j+d] * (1 + x[j+d])
    end
    return a
end
@inline lv25_generalized_broyden_banded_objective(x, j, lo, hi, p) =
    abs(lv25_generalized_broyden_banded_residual(x, j, lo, hi))^p
