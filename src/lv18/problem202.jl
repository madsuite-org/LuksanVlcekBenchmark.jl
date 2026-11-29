# Problem 202 (only in test18.for, not in V-767): test18.for NEXT = 33.

function lv18_problem202_model end
function lv18_problem202_recipe end
function lv18_problem202_args end
lv18_problem202_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem202_round(N) = (N = max(N, 3); N)
@inline lv18_problem202_main(x, k) = x[k] - 0.1 * x[k+1]^2
@inline lv18_problem202_last(x, n) = x[n] - 0.1 * x[1]^2
