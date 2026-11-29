# Attracting-repelling problem: V-1064 Problem 44, test25.for NEXT = 44.
# f = 1/2 sum of the 2(N-1) squared residuals.

function lv25_attracting_repelling_model end
function lv25_attracting_repelling_recipe end
function lv25_attracting_repelling_args end
lv25_attracting_repelling_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_attracting_repelling_round(N) = (N = max(N, 3); N)
@inline lv25_attracting_repelling_start(i) = isodd(i) ? -1.2 : 1.0
# Residual 1.
@inline lv25_attracting_repelling_first(x) = 0.5 * (x[1] - 1)^2
# Residual 2i, i = 1, ..., N-1.
@inline lv25_attracting_repelling_even(x, i) = 0.5 * (10 * (x[i]^2 - x[i+1]))^2
# Residual 2i + 1, i = 1, ..., N-2.
@inline lv25_attracting_repelling_odd(x, i) =
    0.5 * (2 * exp(-(x[i] - x[i+1])^2) + exp(-2 * (x[i+1] - x[i+2])^2))^2
