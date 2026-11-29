# Chained Wood function: V-1064 Problem 2, test25.for NEXT = 2.

function lv25_chained_wood_model end
function lv25_chained_wood_recipe end
function lv25_chained_wood_args end
# The size the reference uses for a requested N (TIUS25).
lv25_chained_wood_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_wood_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline lv25_chained_wood_start(i) = isodd(i) ? (i <= 4 ? -3.0 : -2.0) : (i <= 4 ? -1.0 : 0.0)
# Term for j = 2i, i = 1, …, N/2 - 1.
@inline lv25_chained_wood_objective(x, i) =
    100 * (x[2i-1]^2 - x[2i])^2 + (x[2i-1] - 1)^2 + 90 * (x[2i+1]^2 - x[2i+2])^2 + (x[2i+1] - 1)^2 +
    10 * (x[2i] + x[2i+2] - 2)^2 + (x[2i] - x[2i+2])^2 / 10
