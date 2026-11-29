# Trigexp 2: V-767 Problem 4.5, test18.for NEXT = 5.
# The equations F(x) = 0, one per variable.

function lv18_trigexp2_model end
function lv18_trigexp2_recipe end
function lv18_trigexp2_args end
lv18_trigexp2_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); mod(N, 2) == 1 ? N : N - 1)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_trigexp2_round(N) = (N = max(N, 3); mod(N, 2) == 1 ? N : N - 1)
# Odd equation k: the part coupling to x[k-2], x[k-1] (absent for k = 1) and
# the part coupling to x[k+1], x[k+2] (absent for k = N).
@inline lv18_trigexp2_behind(x, k) = -6 * (x[k-2] - x[k])^3 + 10 - 4 * x[k-1] -
    2 * sin(x[k-2] - x[k-1] - x[k]) * sin(x[k-2] + x[k-1] - x[k])
@inline lv18_trigexp2_ahead(x, k) = 3 * (x[k] - x[k+2])^3 - 5 + 2 * x[k+1] +
    sin(x[k] - x[k+1] - x[k+2]) * sin(x[k] + x[k+1] - x[k+2])
@inline lv18_trigexp2_first(x) = lv18_trigexp2_ahead(x, 1)
@inline lv18_trigexp2_odd(x, k) = lv18_trigexp2_behind(x, k) + lv18_trigexp2_ahead(x, k)
@inline lv18_trigexp2_last(x, n) = lv18_trigexp2_behind(x, n)
@inline lv18_trigexp2_even(x, k) = 4 * x[k] - (x[k-1] - x[k+1]) * exp(x[k-1] - x[k] - x[k+1]) - 3
