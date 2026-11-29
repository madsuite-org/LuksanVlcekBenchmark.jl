# Structured Jacobian problem: V-767 Problem 4.10, test18.for NEXT = 10.
# The equations F(x) = 0, one per variable; every equation also contains the
# same combination of the last five variables.

function lv18_structured_jacobian_model end
function lv18_structured_jacobian_recipe end
function lv18_structured_jacobian_args end
lv18_structured_jacobian_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_structured_jacobian_round(N) = (N = max(N, 7); N)
@inline lv18_structured_jacobian_tail(x, n) = 3 * x[n-4] - x[n-3] - x[n-2] + x[n-1] / 2 - x[n] + 1
@inline lv18_structured_jacobian_first(x, n) = -2 * x[1]^2 + 3 * x[1] - 2 * x[2] + lv18_structured_jacobian_tail(x, n)
@inline lv18_structured_jacobian_middle(x, k, n) = -2 * x[k]^2 + 3 * x[k] - x[k-1] - 2 * x[k+1] + lv18_structured_jacobian_tail(x, n)
@inline lv18_structured_jacobian_last(x, n) = -2 * x[n]^2 + 3 * x[n] - x[n-1] + lv18_structured_jacobian_tail(x, n)
