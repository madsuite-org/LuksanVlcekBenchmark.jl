# Poisson problem 2: V-767 Problem 4.26, test18.for NEXT = 26.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.
# `s` is the step in units of the unknown: s = M + 1; `p` is pi.

function lv18_poisson2_model end
function lv18_poisson2_recipe end
function lv18_poisson2_args end
lv18_poisson2_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_poisson2_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_poisson2_side(N) = isqrt(N)
@inline lv18_poisson2_par(M) = 1 / (M + 1)^2
@inline lv18_poisson2_center(x, i, j, M, par, p) =
    4 * x[i+(j-1)*M] - par * sin(2 * p * x[i+(j-1)*M]) -
    10000 * ((i / (M + 1) - 0.25)^2 + (j / (M + 1) - 0.75)^2) * par
# Differences along one direction; `d` is the stride (1 for i, M for j).
@inline lv18_poisson2_first(x, k, d, M, par, p) = -x[k+d] - par * sin(p * x[k+d] * (M + 1))
@inline lv18_poisson2_middle(x, k, d, M, par, p) = -x[k+d] - x[k-d] - par * sin(p * (x[k+d] - x[k-d]) * (M + 1))
@inline lv18_poisson2_last(x, k, d, M, par, p) = -x[k-d] + par * sin(p * x[k-d] * (M + 1))
