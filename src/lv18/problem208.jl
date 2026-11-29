# Problem 208 (only in test18.for, not in V-767): test18.for NEXT = 36.

function lv18_problem208_model end
function lv18_problem208_recipe end
function lv18_problem208_args end
lv18_problem208_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem208_round(N) = (N = max(N, 7); N)
# Equation k couples x[j] for max(1, k-3) <= j <= min(N, k+3).
@inline lv18_problem208_center(x, k) = (1 + x[k]^2) * x[k] + 1
@inline lv18_problem208_neighbour(x, k, d) = -(x[k+d] + x[k+d]^2)
