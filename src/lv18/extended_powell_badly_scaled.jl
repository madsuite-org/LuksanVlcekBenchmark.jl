# Extended Powell badly scaled function: V-767 Problem 4.16, test18.for NEXT = 16.
# The equations F(x) = 0, one per variable, in pairs.

function lv18_extended_powell_badly_scaled_model end
function lv18_extended_powell_badly_scaled_recipe end
function lv18_extended_powell_badly_scaled_args end
lv18_extended_powell_badly_scaled_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_extended_powell_badly_scaled_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv18_extended_powell_badly_scaled_start(i) = mod(i, 2) == 1 ? 0.0 : 1.0
@inline lv18_extended_powell_badly_scaled_odd(x, k) = 10000 * x[k] * x[k+1] - 1
@inline lv18_extended_powell_badly_scaled_even(x, k) = exp(-x[k-1]) + exp(-x[k]) - 1.0001
