# Tridiagonal exponential problem: V-1064 Problem 57, test25.for NEXT = 57.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_tridiagonal_exponential_model end
function lv25_tridiagonal_exponential_recipe end
function lv25_tridiagonal_exponential_args end
# The size the reference uses for a requested N (TIUS25).
lv25_tridiagonal_exponential_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_tridiagonal_exponential_round(N) = (N = max(N, 3); N)
@inline lv25_tridiagonal_exponential_first(x) = (x[1] - exp(cos(x[1] + x[2])))^2 / 2
@inline lv25_tridiagonal_exponential_mid(x, k) = (x[k] - exp(cos(k * (x[k-1] + x[k] + x[k+1]))))^2 / 2
@inline lv25_tridiagonal_exponential_last(x, n) = (x[n] - exp(cos(n * (x[n-1] + x[n]))))^2 / 2
