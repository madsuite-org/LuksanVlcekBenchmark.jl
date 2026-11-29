# Toint quadratic merging problem: V-1064 Problem 31, test25.for NEXT = 31.
# f = 1/2 sum of 3(N-2) squared residuals, six per block (x[k], ..., x[k+3]), k = 1, 3, 5, ...

function lv25_toint_quadratic_merging_model end
function lv25_toint_quadratic_merging_recipe end
function lv25_toint_quadratic_merging_args end
lv25_toint_quadratic_merging_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_toint_quadratic_merging_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline function lv25_toint_quadratic_merging_objective(x, k)
    a, b, c, d = x[k], x[k+1], x[k+2], x[k+3]
    return 0.5 * (a + 3 * b * (c - 1) + d^2 - 1)^2 +
           0.5 * ((a + b)^2 + (c - 1)^2 - d - 3)^2 +
           0.5 * (a * b - c * d)^2 +
           0.5 * (2 * a * c + b * d - 3)^2 +
           0.5 * ((a + b + c + d)^2 + (a - 1)^2)^2 +
           0.5 * (a * b * c * d + (d - 1)^2 - 1)^2
end
