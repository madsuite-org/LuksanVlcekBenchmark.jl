# Bratu problem: V-767 Problem 4.24, test18.for NEXT = 24.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.

function lv18_bratu_model end
function lv18_bratu_recipe end
function lv18_bratu_args end
lv18_bratu_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_bratu_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M of the size N = M^2.
lv18_bratu_side(N) = isqrt(N)
@inline lv18_bratu_par(M) = 6.7 / (M + 1)^2
@inline lv18_bratu_center(x, i, j, M, par) = 4 * x[i+(j-1)*M] - par * exp(x[i+(j-1)*M])
# Neighbour terms, each present only where the neighbour is in the grid.
@inline lv18_bratu_west(x, i, j, M) = -x[i+(j-1)*M-1]
@inline lv18_bratu_east(x, i, j, M) = -x[i+(j-1)*M+1]
@inline lv18_bratu_south(x, i, j, M) = -x[i+(j-1)*M-M]
@inline lv18_bratu_north(x, i, j, M) = -x[i+(j-1)*M+M]
