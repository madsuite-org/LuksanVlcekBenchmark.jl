# Structured Jacobian problem: V-1064 Problem 41, test25.for NEXT = 41.
# f = 1/2 sum of the N squared equations; every equation contains the same
# combination of the last five variables.

function lv25_structured_jacobian_model end
function lv25_structured_jacobian_recipe end
function lv25_structured_jacobian_args end
lv25_structured_jacobian_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_structured_jacobian_round(N) = (N = max(N, 7); N)
@inline lv25_structured_jacobian_tail(x, n) = 3 * x[n-4] - x[n-3] - x[n-2] + 0.5 * x[n-1] - x[n] + 1
@inline lv25_structured_jacobian_first(x, n) =
    0.5 * (-2 * x[1]^2 + 3 * x[1] - 2 * x[2] + lv25_structured_jacobian_tail(x, n))^2
@inline lv25_structured_jacobian_middle(x, k, n) =
    0.5 * (-2 * x[k]^2 + 3 * x[k] - x[k-1] - 2 * x[k+1] + lv25_structured_jacobian_tail(x, n))^2
@inline lv25_structured_jacobian_last(x, n) =
    0.5 * (-2 * x[n]^2 + 3 * x[n] - x[n-1] + lv25_structured_jacobian_tail(x, n))^2
