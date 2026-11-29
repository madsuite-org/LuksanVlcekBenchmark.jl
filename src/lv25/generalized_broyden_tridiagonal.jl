# Generalized Broyden tridiagonal function: V-1064 Problem 5, test25.for NEXT = 5.

function lv25_generalized_broyden_tridiagonal_model end
function lv25_generalized_broyden_tridiagonal_recipe end
function lv25_generalized_broyden_tridiagonal_args end
# The size the reference uses for a requested N (TIUS25).
lv25_generalized_broyden_tridiagonal_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_broyden_tridiagonal_round(N) = (N = max(N, 3); N)
const lv25_generalized_broyden_tridiagonal_p = 7.0 / 3.0
# Residual j; `lo`/`hi` say whether x[j-1] / x[j+1] exist (false at j = 1 / j = N).
@inline function lv25_generalized_broyden_tridiagonal_residual(x, j, lo, hi)
    a = (3 - 2 * x[j]) * x[j] + 1
    lo && (a = a - x[j-1])
    hi && (a = a - x[j+1])
    return a
end
@inline lv25_generalized_broyden_tridiagonal_objective(x, j, lo, hi, p) =
    abs(lv25_generalized_broyden_tridiagonal_residual(x, j, lo, hi))^p
