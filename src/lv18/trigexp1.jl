# Trigexp 1: V-767 Problem 4.4, test18.for NEXT = 4.
# The equations F(x) = 0, one per variable.

function lv18_trigexp1_model end
function lv18_trigexp1_recipe end
function lv18_trigexp1_args end
lv18_trigexp1_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_trigexp1_round(N) = (N = max(N, 3); N)
@inline lv18_trigexp1_ahead(x, k) = 3 * x[k]^3 + 2 * x[k+1] - 5 + sin(x[k] - x[k+1]) * sin(x[k] + x[k+1])
@inline lv18_trigexp1_behind(x, k) = 4 * x[k] - x[k-1] * exp(x[k-1] - x[k]) - 3
@inline lv18_trigexp1_first(x) = lv18_trigexp1_ahead(x, 1)
@inline lv18_trigexp1_middle(x, k) = lv18_trigexp1_ahead(x, k) + lv18_trigexp1_behind(x, k)
@inline lv18_trigexp1_last(x, n) = lv18_trigexp1_behind(x, n)
