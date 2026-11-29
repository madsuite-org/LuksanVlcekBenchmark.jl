# Chained and modified problem HS48: V-1064 Problem 35, test25.for NEXT = 35.
# f = 1/2 sum of squared residuals, seven per block (x[k], ..., x[k+4]), k = 1, 4, 7, ..., N-4.

function lv25_chained_modified_hs48_model end
function lv25_chained_modified_hs48_recipe end
function lv25_chained_modified_hs48_args end
lv25_chained_modified_hs48_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N - 5, 3))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_modified_hs48_round(N) = (N = max(N, 5); N - mod(N - 5, 3))
@inline function lv25_chained_modified_hs48_objective(x, k)
    return 0.5 * (10 * (x[k]^2 - x[k+1]))^2 +
           0.5 * (10 * (x[k+1]^2 - x[k+2]))^2 +
           0.5 * ((x[k+2] - x[k+3])^2)^2 +
           0.5 * ((x[k+3] - x[k+4])^2)^2 +
           0.5 * (x[k] + x[k+1]^2 + x[k+2] - 30)^2 +
           0.5 * (x[k+1] - x[k+2]^2 + x[k+3] - 10)^2 +
           0.5 * (x[k] * x[k+4] - 10)^2
end
