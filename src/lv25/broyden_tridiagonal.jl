# Broyden tridiagonal function (sum of squares): V-1064 Problem 25, test25.for NEXT = 25.

function lv25_broyden_tridiagonal_model end
function lv25_broyden_tridiagonal_recipe end
function lv25_broyden_tridiagonal_args end
# The size the reference uses for a requested N (TIUS25).
lv25_broyden_tridiagonal_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_broyden_tridiagonal_round(N) = (N = max(N, 2); N)
# Residual k; `lo`/`hi` say whether x[k-1] / x[k+1] exist.
@inline function lv25_broyden_tridiagonal_residual(x, k, lo, hi)
    a = (3 - 2 * x[k]) * x[k] + 1
    lo && (a = a - x[k-1])
    hi && (a = a - 2 * x[k+1])
    return a
end
@inline lv25_broyden_tridiagonal_objective(x, k, lo, hi) = lv25_broyden_tridiagonal_residual(x, k, lo, hi)^2 / 2
