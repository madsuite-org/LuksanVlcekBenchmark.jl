# Tridiagonal system: V-767 Problem 4.7, test18.for NEXT = 7.
# The equations F(x) = 0, one per variable.

function lv18_tridiagonal_system_model end
function lv18_tridiagonal_system_recipe end
function lv18_tridiagonal_system_args end
lv18_tridiagonal_system_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_tridiagonal_system_round(N) = (N = max(N, 3); N)
@inline lv18_tridiagonal_system_behind(x, k) = 8 * x[k] * (x[k]^2 - x[k-1]) - 2 * (1 - x[k])
@inline lv18_tridiagonal_system_ahead(x, k) = 4 * (x[k] - x[k+1]^2)
@inline lv18_tridiagonal_system_first(x) = lv18_tridiagonal_system_ahead(x, 1)
@inline lv18_tridiagonal_system_middle(x, k) = lv18_tridiagonal_system_behind(x, k) + lv18_tridiagonal_system_ahead(x, k)
@inline lv18_tridiagonal_system_last(x, n) = lv18_tridiagonal_system_behind(x, n)
