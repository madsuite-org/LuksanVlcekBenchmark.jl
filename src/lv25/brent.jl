# Brent problem: V-1064 Problem 58, test25.for NEXT = 58.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_brent_model end
function lv25_brent_recipe end
function lv25_brent_args end
# The size the reference uses for a requested N (TIUS25).
lv25_brent_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_brent_round(N) = (N = max(N, 3); N)
@inline lv25_brent_first(x) = (3 * x[1] * (x[2] - 2 * x[1]) + x[2]^2 / 4)^2 / 2
@inline lv25_brent_mid(x, k) = (3 * x[k] * (x[k+1] - 2 * x[k] + x[k-1]) + (x[k+1] - x[k-1])^2 / 4)^2 / 2
@inline lv25_brent_last(x, n) = (3 * x[n] * (20 - 2 * x[n] + x[n-1]) + (20 - x[n-1])^2 / 4)^2 / 2
