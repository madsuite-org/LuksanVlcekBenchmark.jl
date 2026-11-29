# Extended Powell singular function: V-767 Problem 4.12, test18.for NEXT = 12.
# The equations F(x) = 0, one per variable, in blocks of four. The square-root
# constants are the truncated decimals test18.for uses.

function lv18_extended_powell_singular_model end
function lv18_extended_powell_singular_recipe end
function lv18_extended_powell_singular_args end
lv18_extended_powell_singular_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_extended_powell_singular_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv18_extended_powell_singular_start(i) = mod(i, 4) == 1 ? 3.0 : mod(i, 4) == 2 ? -1.0 : mod(i, 4) == 3 ? 0.0 : 1.0
@inline lv18_extended_powell_singular_eq1(x, k) = x[k] + 10 * x[k+1]
@inline lv18_extended_powell_singular_eq2(x, k) = 2.23606797749979 * (x[k+1] - x[k+2])
@inline lv18_extended_powell_singular_eq3(x, k) = (x[k-1] - 2 * x[k])^2
@inline lv18_extended_powell_singular_eq4(x, k) = 3.16227766016838 * (x[k-3] - x[k])^2
