# Problem 213 (only in test18.for, not in V-767): test18.for NEXT = 38.

function lv18_problem213_model end
function lv18_problem213_recipe end
function lv18_problem213_args end
lv18_problem213_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem213_round(N) = (N = max(N, 3); N)
# s = (1 / (N + 1))^2; the boundary value 1 enters equation N.
@inline lv18_problem213_center(x, k, s) = 2 * x[k] + s * (x[k] + sin(x[k]))
@inline lv18_problem213_west(x, k) = -x[k-1]
@inline lv18_problem213_east(x, k) = -x[k+1]
@inline lv18_problem213_boundary(x, k) = 0 * x[k] - 1
