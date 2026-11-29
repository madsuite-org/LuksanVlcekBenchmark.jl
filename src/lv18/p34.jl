# Problem 34 (only in test18.for, not in V-767): test18.for NEXT = 34.

function lv18_p34_model end
function lv18_p34_recipe end
function lv18_p34_args end
lv18_p34_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_p34_round(N) = (N = max(N, 3); N)
# h2 = (1 / (N + 1))^2.
@inline lv18_p34_center(x, k, h2) = -2 * x[k] - h2 * exp(x[k])
@inline lv18_p34_west(x, k) = x[k-1]
@inline lv18_p34_east(x, k) = x[k+1]
