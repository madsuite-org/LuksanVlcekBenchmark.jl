# Trigexp problem 1: V-1064 Problem 47, test25.for NEXT = 47.
# f = 1/2 sum of the N squared equations.

function lv25_trigexp1_model end
function lv25_trigexp1_recipe end
function lv25_trigexp1_args end
lv25_trigexp1_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_trigexp1_round(N) = (N = max(N, 3); N)
@inline lv25_trigexp1_trig(x, k) = 3 * x[k]^3 + 2 * x[k+1] - 5 + sin(x[k] - x[k+1]) * sin(x[k] + x[k+1])
@inline lv25_trigexp1_exp(x, k) = 4 * x[k] - x[k-1] * exp(x[k-1] - x[k]) - 3
@inline lv25_trigexp1_first(x) = 0.5 * lv25_trigexp1_trig(x, 1)^2
@inline lv25_trigexp1_middle(x, k) = 0.5 * (lv25_trigexp1_trig(x, k) + lv25_trigexp1_exp(x, k))^2
@inline lv25_trigexp1_last(x, n) = 0.5 * lv25_trigexp1_exp(x, n)^2
