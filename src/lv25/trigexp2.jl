# Trigexp problem 2: V-1064 Problem 48, test25.for NEXT = 48.
# f = 1/2 sum of the N squared equations; N is odd.

function lv25_trigexp2_model end
function lv25_trigexp2_recipe end
function lv25_trigexp2_args end
lv25_trigexp2_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); isodd(N) ? N : N - 1)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_trigexp2_round(N) = (N = max(N, 3); isodd(N) ? N : N - 1)
# Part of odd equation k that couples to x[k-2], x[k-1] (absent for k = 1).
@inline lv25_trigexp2_back(x, k) =
    -6 * (x[k-2] - x[k])^3 + 10 - 4 * x[k-1] - 2 * sin(x[k-2] - x[k-1] - x[k]) * sin(x[k-2] + x[k-1] - x[k])
# Part of odd equation k that couples to x[k+1], x[k+2] (absent for k = N).
@inline lv25_trigexp2_forward(x, k) =
    3 * (x[k] - x[k+2])^3 - 5 + 2 * x[k+1] + sin(x[k] - x[k+1] - x[k+2]) * sin(x[k] + x[k+1] - x[k+2])
@inline lv25_trigexp2_first(x) = 0.5 * lv25_trigexp2_forward(x, 1)^2
@inline lv25_trigexp2_odd(x, k) = 0.5 * (lv25_trigexp2_back(x, k) + lv25_trigexp2_forward(x, k))^2
@inline lv25_trigexp2_last(x, n) = 0.5 * lv25_trigexp2_back(x, n)^2
@inline lv25_trigexp2_even(x, k) = 0.5 * (4 * x[k] - (x[k-1] - x[k+1]) * exp(x[k-1] - x[k] - x[k+1]) - 3)^2
