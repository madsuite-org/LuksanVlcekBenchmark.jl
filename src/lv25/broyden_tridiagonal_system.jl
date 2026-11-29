# Broyden tridiagonal system: V-1064 Problem 54, test25.for NEXT = 54.
# f = 1/2 sum of the N squared equations.

function lv25_broyden_tridiagonal_system_model end
function lv25_broyden_tridiagonal_system_recipe end
function lv25_broyden_tridiagonal_system_args end
lv25_broyden_tridiagonal_system_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_broyden_tridiagonal_system_round(N) = (N = max(N, 3); N)
@inline lv25_broyden_tridiagonal_system_first(x) = 0.5 * (x[1] * (0.5 * x[1] - 3) - 1 + 2 * x[2])^2
@inline lv25_broyden_tridiagonal_system_middle(x, k) = 0.5 * (x[k-1] + x[k] * (0.5 * x[k] - 3) - 1 + 2 * x[k+1])^2
@inline lv25_broyden_tridiagonal_system_last(x, n) = 0.5 * (x[n-1] + x[n] * (0.5 * x[n] - 3) - 1)^2
