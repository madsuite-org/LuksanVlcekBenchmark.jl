# Countercurrent reactors problem 1 (modified): V-767 Problem 4.1, test18.for NEXT = 1.
# The equations F(x) = 0, one per variable.

function lv18_countercurrent_reactors1_model end
function lv18_countercurrent_reactors1_recipe end
function lv18_countercurrent_reactors1_args end
lv18_countercurrent_reactors1_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_countercurrent_reactors1_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline function lv18_countercurrent_reactors1_start(i)
    r = mod(i, 8)
    return r == 1 ? 0.1 : (r == 2 || r == 0) ? 0.2 : (r == 3 || r == 7) ? 0.3 : (r == 4 || r == 6) ? 0.4 : 0.5
end
const lv18_countercurrent_reactors1_a = 0.5
@inline lv18_countercurrent_reactors1_first(x, a) = a - (1 - a) * x[3] - x[1] * (1 + 4 * x[2])
@inline lv18_countercurrent_reactors1_second(x, a) = -(2 - a) * x[4] - x[2] * (1 + 4 * x[1])
@inline lv18_countercurrent_reactors1_odd(x, a, k) = a * x[k-2] - (1 - a) * x[k+2] - x[k] * (1 + 4 * x[k+1])
@inline lv18_countercurrent_reactors1_even(x, a, k) = a * x[k-2] - (2 - a) * x[k+2] - x[k] * (1 + 4 * x[k-1])
@inline lv18_countercurrent_reactors1_penultimate(x, a, n) = a * x[n-3] - x[n-1] * (1 + 4 * x[n])
@inline lv18_countercurrent_reactors1_last(x, a, n) = a * x[n-2] - (2 - a) - x[n] * (1 + 4 * x[n-1])
