# Singular Broyden problem: V-1064 Problem 49, test25.for NEXT = 49.
# f = 1/2 sum of the N squared equations, each the square of a Broyden tridiagonal residual.

function lv25_singular_broyden_model end
function lv25_singular_broyden_recipe end
function lv25_singular_broyden_args end
lv25_singular_broyden_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_singular_broyden_round(N) = (N = max(N, 3); N)
@inline lv25_singular_broyden_first(x) = 0.5 * (((3 - 2 * x[1]) * x[1] - 2 * x[2] + 1)^2)^2
@inline lv25_singular_broyden_middle(x, k) = 0.5 * (((3 - 2 * x[k]) * x[k] - x[k-1] - 2 * x[k+1] + 1)^2)^2
@inline lv25_singular_broyden_last(x, n) = 0.5 * (((3 - 2 * x[n]) * x[n] - x[n-1] + 1)^2)^2
