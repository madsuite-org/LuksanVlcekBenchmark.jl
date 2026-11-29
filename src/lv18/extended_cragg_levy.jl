# Extended Cragg and Levy function: V-767 Problem 4.13, test18.for NEXT = 13.
# The equations F(x) = 0, one per variable, in blocks of four.

function lv18_extended_cragg_levy_model end
function lv18_extended_cragg_levy_recipe end
function lv18_extended_cragg_levy_args end
lv18_extended_cragg_levy_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_extended_cragg_levy_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv18_extended_cragg_levy_start(i) = mod(i, 4) == 1 ? 1.0 : 2.0
@inline lv18_extended_cragg_levy_eq1(x, k) = (exp(x[k]) - x[k+1])^2
@inline lv18_extended_cragg_levy_eq2(x, k) = 10 * (x[k] - x[k+1])^3
@inline lv18_extended_cragg_levy_eq3(x, k) = (sin(x[k] - x[k+1]) / cos(x[k] - x[k+1]))^2
@inline lv18_extended_cragg_levy_eq4(x, k) = x[k] - 1
