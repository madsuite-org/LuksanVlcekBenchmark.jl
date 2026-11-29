# Problem 207 (only in test18.for, not in V-767): test18.for NEXT = 35.

function lv18_problem207_model end
function lv18_problem207_recipe end
function lv18_problem207_args end
lv18_problem207_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem207_round(N) = (N = max(N, 3); N)
@inline lv18_problem207_center(x, k) = (3 - 0.1 * x[k]) * x[k] + 1
@inline lv18_problem207_west(x, k) = -x[k-1]
@inline lv18_problem207_east(x, k) = -2 * x[k+1]
