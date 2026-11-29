# Brent problem: V-767 Problem 4.20, test18.for NEXT = 20.
# The equations F(x) = 0, one per variable.

function lv18_brent_model end
function lv18_brent_recipe end
function lv18_brent_args end
lv18_brent_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_brent_round(N) = (N = max(N, 3); N)
@inline lv18_brent_first(x) = 3 * x[1] * (x[2] - 2 * x[1]) + x[2]^2 / 4
@inline lv18_brent_middle(x, k) = 3 * x[k] * (x[k+1] - 2 * x[k] + x[k-1]) + (x[k+1] - x[k-1])^2 / 4
@inline lv18_brent_last(x, n) = 3 * x[n] * (20 - 2 * x[n] + x[n-1]) + (20 - x[n-1])^2 / 4
