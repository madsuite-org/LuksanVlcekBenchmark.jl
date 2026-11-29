# Chained Powell singular function: V-1064 Problem 3, test25.for NEXT = 3.

function lv25_chained_powell_singular_model end
function lv25_chained_powell_singular_recipe end
function lv25_chained_powell_singular_args end
# The size the reference uses for a requested N (TIUS25).
lv25_chained_powell_singular_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_powell_singular_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline lv25_chained_powell_singular_start(i) =
    mod(i, 4) == 1 ? 3.0 : mod(i, 4) == 2 ? -1.0 : mod(i, 4) == 3 ? 0.0 : 1.0
# Term for j = 2i, i = 1, …, N/2 - 1.
@inline lv25_chained_powell_singular_objective(x, i) =
    (x[2i-1] + 10 * x[2i])^2 + 5 * (x[2i+1] - x[2i+2])^2 + (x[2i] - 2 * x[2i+1])^4 +
    10 * (x[2i-1] - x[2i+2])^4
