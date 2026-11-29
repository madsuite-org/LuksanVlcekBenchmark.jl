# Countercurrent reactors problem 2 (modified): V-767 Problem 4.2, test18.for NEXT = 2.
# The equations F(x) = 0, one per variable.

function lv18_countercurrent_reactors2_model end
function lv18_countercurrent_reactors2_recipe end
function lv18_countercurrent_reactors2_args end
# The Fortran accepts N = 5, rounds it to 4, and then reads X(5) in equation 3;
# 6 is the smallest size every equation stays within.
lv18_countercurrent_reactors2_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_countercurrent_reactors2_round(N) = (N = max(N, 6); N - mod(N, 2))
@inline function lv18_countercurrent_reactors2_start(i)
    r = mod(i, 8)
    return r == 1 ? 0.1 : (r == 2 || r == 0) ? 0.2 : (r == 3 || r == 7) ? 0.3 : (r == 4 || r == 6) ? 0.4 : 0.5
end
const lv18_countercurrent_reactors2_a = 0.414214
@inline lv18_countercurrent_reactors2_first(x, a) = x[1] - (1 - x[1]) * x[3] - a * (1 + 4 * x[2])
@inline lv18_countercurrent_reactors2_second(x, a) = -(1 - x[1]) * x[4] - a * (1 + 4 * x[2])
@inline lv18_countercurrent_reactors2_third(x, a) = a * x[1] - (1 - x[1]) * x[5] - x[3] * (1 + 4 * x[2])
@inline lv18_countercurrent_reactors2_middle(x, k) = x[1] * x[k-2] - (1 - x[1]) * x[k+2] - x[k] * (1 + 4 * x[k-1])
@inline lv18_countercurrent_reactors2_penultimate(x, n) = x[1] * x[n-3] - x[n-1] * (1 + 4 * x[n-2])
@inline lv18_countercurrent_reactors2_last(x, n) = x[1] * x[n-2] - (1 - x[1]) - x[n] * (1 + 4 * x[n-1])
