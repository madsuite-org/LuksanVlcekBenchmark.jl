# Extended Powell badly scaled function: V-1064 Problem 55, test25.for NEXT = 55.
# f = 1/2 sum of the N squared residuals, two per pair (x[k], x[k+1]), k odd.

function lv25_extended_powell_badly_scaled_model end
function lv25_extended_powell_badly_scaled_recipe end
function lv25_extended_powell_badly_scaled_args end
lv25_extended_powell_badly_scaled_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_powell_badly_scaled_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_extended_powell_badly_scaled_start(i) = isodd(i) ? 0.0 : 1.0
@inline lv25_extended_powell_badly_scaled_objective(x, k) =
    0.5 * (10000 * x[k] * x[k+1] - 1)^2 + 0.5 * (exp(-x[k]) + exp(-x[k+1]) - 1.0001)^2
