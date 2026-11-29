# Singular Broyden problem: V-767 Problem 4.6, test18.for NEXT = 6.
# The equations F(x) = 0, one per variable.

function lv18_singular_broyden_model end
function lv18_singular_broyden_recipe end
function lv18_singular_broyden_args end
lv18_singular_broyden_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_singular_broyden_round(N) = (N = max(N, 3); N)
@inline lv18_singular_broyden_first(x) = ((3 - 2 * x[1]) * x[1] - 2 * x[2] + 1)^2
@inline lv18_singular_broyden_middle(x, k) = ((3 - 2 * x[k]) * x[k] - x[k-1] - 2 * x[k+1] + 1)^2
@inline lv18_singular_broyden_last(x, n) = ((3 - 2 * x[n]) * x[n] - x[n-1] + 1)^2
