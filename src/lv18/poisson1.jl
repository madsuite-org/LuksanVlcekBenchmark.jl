# Poisson problem 1: V-767 Problem 4.25, test18.for NEXT = 25.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.

function lv18_poisson1_model end
function lv18_poisson1_recipe end
function lv18_poisson1_args end
lv18_poisson1_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_poisson1_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_poisson1_side(N) = isqrt(N)
@inline lv18_poisson1_par(M) = 1 / (M + 1)^2
@inline lv18_poisson1_center(x, i, j, M, par) =
    4 * x[i+(j-1)*M] + par * x[i+(j-1)*M]^3 / (1 + par * i^2 + par * j^2)
# Neighbour terms inside the grid, and the boundary values where the neighbour
# is outside (1 on the sides i = 1 and j = 1, 2 - exp(.) on the sides i = M and j = M).
@inline lv18_poisson1_west(x, i, j, M) = -x[i+(j-1)*M-1]
@inline lv18_poisson1_east(x, i, j, M) = -x[i+(j-1)*M+1]
@inline lv18_poisson1_south(x, i, j, M) = -x[i+(j-1)*M-M]
@inline lv18_poisson1_north(x, i, j, M) = -x[i+(j-1)*M+M]
@inline lv18_poisson1_low_boundary() = -1
@inline lv18_poisson1_high_boundary(t, M) = -2 + exp(t / (M + 1))
