# Broyden tridiagonal function: V-767 Problem 4.14, test18.for NEXT = 14.
# The equations F(x) = 0, one per variable.

function lv18_broyden_tridiagonal_model end
function lv18_broyden_tridiagonal_recipe end
function lv18_broyden_tridiagonal_args end
lv18_broyden_tridiagonal_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_broyden_tridiagonal_round(N) = (N = max(N, 3); N)
@inline lv18_broyden_tridiagonal_first(x) = x[1] * (x[1] / 2 - 3) - 1 + 2 * x[2]
@inline lv18_broyden_tridiagonal_middle(x, k) = x[k-1] + x[k] * (x[k] / 2 - 3) - 1 + 2 * x[k+1]
@inline lv18_broyden_tridiagonal_last(x, n) = x[n-1] + x[n] * (x[n] / 2 - 3) - 1
