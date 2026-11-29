# Problem 212 (only in test18.for, not in V-767): test18.for NEXT = 37.

function lv18_problem212_model end
function lv18_problem212_recipe end
function lv18_problem212_args end
lv18_problem212_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem212_round(N) = (N = max(N, 2); N)
@inline lv18_problem212_first(x) = x[1]
@inline lv18_problem212_other(x, k) = cos(x[k-1]) + x[k] - 1
