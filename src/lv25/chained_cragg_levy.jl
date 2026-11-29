# Chained Cragg and Levy function: V-1064 Problem 4, test25.for NEXT = 4.

function lv25_chained_cragg_levy_model end
function lv25_chained_cragg_levy_recipe end
function lv25_chained_cragg_levy_args end
# The size the reference uses for a requested N (TIUS25).
lv25_chained_cragg_levy_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_cragg_levy_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline lv25_chained_cragg_levy_start(i) = i == 1 ? 1.0 : 2.0
# Term for j = 2i, i = 1, …, N/2 - 1 (the Fortran writes tan as sin/cos).
@inline lv25_chained_cragg_levy_objective(x, i) =
    (exp(x[2i-1]) - x[2i])^4 + 100 * (x[2i] - x[2i+1])^6 + tan(x[2i+1] - x[2i+2])^4 +
    x[2i-1]^8 + (x[2i+2] - 1)^2
