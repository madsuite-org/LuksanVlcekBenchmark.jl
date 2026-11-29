# Problem 214 (only in test18.for, not in V-767): test18.for NEXT = 39.

function lv18_problem214_model end
function lv18_problem214_recipe end
function lv18_problem214_args end
lv18_problem214_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_problem214_round(N) = (N = max(N, 7); N)
# Equation k couples x[j] for max(1, k-5) <= j <= min(N, k+1).
@inline lv18_problem214_center(x, k) = x[k] * (2 + 5 * x[k]^2) + 1
@inline lv18_problem214_neighbour(x, k, d) = -x[k+d] * (1 + x[k+d])
