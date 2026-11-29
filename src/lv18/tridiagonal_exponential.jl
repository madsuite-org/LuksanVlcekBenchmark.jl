# Tridiagonal exponential problem: V-767 Problem 4.18, test18.for NEXT = 18.
# The equations F(x) = 0, one per variable.

function lv18_tridiagonal_exponential_model end
function lv18_tridiagonal_exponential_recipe end
function lv18_tridiagonal_exponential_args end
lv18_tridiagonal_exponential_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_tridiagonal_exponential_round(N) = (N = max(N, 3); N)
@inline lv18_tridiagonal_exponential_first(x) = x[1] - exp(cos(x[1] + x[2]))
@inline lv18_tridiagonal_exponential_middle(x, k) = x[k] - exp(cos(k * (x[k-1] + x[k] + x[k+1])))
@inline lv18_tridiagonal_exponential_last(x, n) = x[n] - exp(cos(n * (x[n-1] + x[n])))
