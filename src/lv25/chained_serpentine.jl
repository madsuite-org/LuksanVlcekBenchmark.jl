# Chained serpentine function: V-1064 Problem 33, test25.for NEXT = 33.
# f = 1/2 sum of 2(N-1) squared residuals, two per pair (x[i], x[i+1]).

function lv25_chained_serpentine_model end
function lv25_chained_serpentine_recipe end
function lv25_chained_serpentine_args end
lv25_chained_serpentine_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_serpentine_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_chained_serpentine_objective(x, i) =
    0.5 * (10 * (2 * x[i] / (1 + x[i]^2) - x[i+1]))^2 + 0.5 * (x[i] - 1)^2
