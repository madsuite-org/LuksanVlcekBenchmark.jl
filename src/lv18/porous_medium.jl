# Porous medium problem: V-767 Problem 4.27, test18.for NEXT = 27.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.

function lv18_porous_medium_model end
function lv18_porous_medium_recipe end
function lv18_porous_medium_args end
lv18_porous_medium_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_porous_medium_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_porous_medium_side(N) = isqrt(N)
@inline lv18_porous_medium_par(M) = 50 / (M + 1)
@inline lv18_porous_medium_start(i, j, M) = 1 - i * j / (M + 1)^2
# The starting point as a vector (it depends on the grid side, not only on k).
lv18_porous_medium_x0(N) = (M = isqrt(N); [lv18_porous_medium_start(i, j, M) for i in 1:M, j in 1:M][:])
@inline lv18_porous_medium_center(x, k) = 8 * x[k]^2
# Differences along i (stride 1, with the convection term `par`) ...
@inline lv18_porous_medium_ifirst(x, k, par) =
    -2 * x[k] * (x[k+1] + 1) - 0.5 * (x[k+1] - 1)^2 - 1.5 * x[k]^2 * (x[k+1] - 1) * par
@inline lv18_porous_medium_imiddle(x, k, par) =
    -2 * x[k] * (x[k+1] + x[k-1]) - 0.5 * (x[k+1] - x[k-1])^2 - 1.5 * x[k]^2 * (x[k+1] - x[k-1]) * par
@inline lv18_porous_medium_ilast(x, k, par) =
    -2 * x[k] * x[k-1] - 0.5 * x[k-1]^2 + 1.5 * x[k]^2 * x[k-1] * par
# ... and along j (stride M).
@inline lv18_porous_medium_jfirst(x, k, M) = -2 * x[k] * (x[k+M] + 1) - 0.5 * (x[k+M] - 1)^2
@inline lv18_porous_medium_jmiddle(x, k, M) = -2 * x[k] * (x[k+M] + x[k-M]) - 0.5 * (x[k+M] - x[k-M])^2
@inline lv18_porous_medium_jlast(x, k, M) = -2 * x[k] * x[k-M] - 0.5 * x[k-M]^2
# The source at the corner i = j = 1.
@inline lv18_porous_medium_corner(x, k, M, par) = 0 * x[k] - par / (M + 1)
