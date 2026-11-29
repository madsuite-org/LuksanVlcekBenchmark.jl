# Seven-diagonal generalization of the Broyden tridiagonal function:
# V-1064 Problem 7, test25.for NEXT = 7.

function lv25_seven_diagonal_broyden_model end
function lv25_seven_diagonal_broyden_recipe end
function lv25_seven_diagonal_broyden_args end
# The size the reference uses for a requested N (TIUS25).
lv25_seven_diagonal_broyden_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_seven_diagonal_broyden_round(N) = (N = max(N, 4); N - mod(N, 2))
const lv25_seven_diagonal_broyden_p = 7.0 / 3.0
# Residual j; `lo`/`hi` say whether x[j-1] / x[j+1] exist (false at j = 1 / j = N).
@inline function lv25_seven_diagonal_broyden_residual(x, j, lo, hi)
    a = (3 - 2 * x[j]) * x[j] + 1
    lo && (a = a - x[j-1])
    hi && (a = a - x[j+1])
    return a
end
@inline lv25_seven_diagonal_broyden_objective1(x, j, lo, hi, p) =
    abs(lv25_seven_diagonal_broyden_residual(x, j, lo, hi))^p
# The coupling term for j = 1, …, K, K = N/2.
@inline lv25_seven_diagonal_broyden_objective2(x, j, K, p) = abs(x[j] + x[j+K])^p
