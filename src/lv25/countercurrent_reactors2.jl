# Countercurrent reactors problem 2 (modified): V-1064 Problem 45, test25.for NEXT = 45.
# f = 1/2 sum of the N squared equations.

function lv25_countercurrent_reactors2_model end
function lv25_countercurrent_reactors2_recipe end
function lv25_countercurrent_reactors2_args end
# The Fortran accepts N = 5, rounds it to 4, and then reads X(5) in equation 3;
# 6 is the smallest size every equation stays within.
lv25_countercurrent_reactors2_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_countercurrent_reactors2_round(N) = (N = max(N, 6); N - mod(N, 2))
@inline function lv25_countercurrent_reactors2_start(i)
    r = mod(i, 8)
    return r == 1 ? 0.1 : (r == 2 || r == 0) ? 0.2 : (r == 3 || r == 7) ? 0.3 : (r == 4 || r == 6) ? 0.4 : 0.5
end
const lv25_countercurrent_reactors2_a = 0.414214
@inline lv25_countercurrent_reactors2_first(x, a) = 0.5 * (x[1] - (1 - x[1]) * x[3] - a * (1 + 4 * x[2]))^2
@inline lv25_countercurrent_reactors2_second(x, a) = 0.5 * (-(1 - x[1]) * x[4] - a * (1 + 4 * x[2]))^2
@inline lv25_countercurrent_reactors2_third(x, a) = 0.5 * (a * x[1] - (1 - x[1]) * x[5] - x[3] * (1 + 4 * x[2]))^2
@inline lv25_countercurrent_reactors2_middle(x, k) =
    0.5 * (x[1] * x[k-2] - (1 - x[1]) * x[k+2] - x[k] * (1 + 4 * x[k-1]))^2
@inline lv25_countercurrent_reactors2_penultimate(x, n) = 0.5 * (x[1] * x[n-3] - x[n-1] * (1 + 4 * x[n-2]))^2
@inline lv25_countercurrent_reactors2_last(x, n) = 0.5 * (x[1] * x[n-2] - (1 - x[1]) - x[n] * (1 + 4 * x[n-1]))^2
