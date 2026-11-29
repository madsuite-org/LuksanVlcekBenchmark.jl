# Chained and modified problem HS47: V-1064 Problem 34, test25.for NEXT = 34.
# f = 1/2 sum of squared residuals, six per block (x[k], ..., x[k+4]), k = 1, 4, 7, ..., N-4.

function lv25_chained_modified_hs47_model end
function lv25_chained_modified_hs47_recipe end
function lv25_chained_modified_hs47_args end
lv25_chained_modified_hs47_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N - 5, 3))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_modified_hs47_round(N) = (N = max(N, 5); N - mod(N - 5, 3))
@inline function lv25_chained_modified_hs47_objective(x, k)
    return 0.5 * (10 * (x[k]^2 - x[k+1]))^2 +
           0.5 * (x[k+2] - 1)^2 +
           0.5 * ((x[k+3] - 1)^2)^2 +
           0.5 * ((x[k+4] - 1)^3)^2 +
           0.5 * (x[k]^2 * x[k+3] + sin(x[k+3] - x[k+4]) - 10)^2 +
           0.5 * (x[k+1] + (x[k+2]^2 * x[k+3])^2 - 20)^2
end
