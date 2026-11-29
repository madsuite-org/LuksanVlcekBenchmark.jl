# Extended Wood problem: V-767 Problem 4.17, test18.for NEXT = 17.
# The equations F(x) = 0, one per variable, in blocks of four.

function lv18_extended_wood_model end
function lv18_extended_wood_recipe end
function lv18_extended_wood_args end
lv18_extended_wood_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_extended_wood_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv18_extended_wood_start(i) = mod(i, 2) == 1 ? -3.0 : -1.0
@inline lv18_extended_wood_eq1(x, k) = -200 * x[k] * (x[k+1] - x[k]^2) - (1 - x[k])
@inline lv18_extended_wood_eq2(x, k) = 200 * (x[k] - x[k-1]^2) + 20.2 * (x[k] - 1) + 19.8 * (x[k+2] - 1)
@inline lv18_extended_wood_eq3(x, k) = -180 * x[k] * (x[k+1] - x[k]^2) - (1 - x[k])
@inline lv18_extended_wood_eq4(x, k) = 180 * (x[k] - x[k-1]^2) + 20.2 * (x[k] - 1) + 19.8 * (x[k-2] - 1)
