# Chained exponential problem: V-1064 Problem 32, test25.for NEXT = 32.
# f = 1/2 sum of 2(N-1) squared residuals, two per pair (x[i], x[i+1]).

function lv25_chained_exponential_model end
function lv25_chained_exponential_recipe end
function lv25_chained_exponential_args end
lv25_chained_exponential_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_exponential_round(N) = (N = max(N, 2); N)
# Residual 2i.
@inline lv25_chained_exponential_even(x, i) = 0.5 * (6 - exp(2 * x[i]) - exp(2 * x[i+1]))^2
# Residual 1.
@inline lv25_chained_exponential_first(x) = 0.5 * (4 - exp(x[1]) - exp(x[2]))^2
# Residual 2i - 1, i = 2, ..., N-1.
@inline lv25_chained_exponential_odd(x, i) =
    0.5 * (8 - exp(3 * x[i-1]) - exp(3 * x[i]) + 4 - exp(x[i]) - exp(x[i+1]))^2
