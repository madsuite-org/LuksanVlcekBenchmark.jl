# Convection-diffusion problem: V-767 Problem 4.28, test18.for NEXT = 28.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.

function lv18_convection_diffusion_model end
function lv18_convection_diffusion_recipe end
function lv18_convection_diffusion_args end
lv18_convection_diffusion_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_convection_diffusion_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_convection_diffusion_side(N) = isqrt(N)
@inline lv18_convection_diffusion_par(M) = 1 / (M + 1)
@inline lv18_convection_diffusion_center(x, i, j, M, par) =
    4 * x[i+(j-1)*M] - 2000 * (par * i) * (par * j) * (1 - par * i) * (1 - par * j) * par^2
# A neighbour at offset -d (backward) or +d (forward), d = 1 or M: diffusion and convection.
@inline lv18_convection_diffusion_backward(x, k, d, par) = -x[k-d] - 20 * par * x[k-d] * x[k]
@inline lv18_convection_diffusion_forward(x, k, d, par) = -x[k+d] + 20 * par * x[k+d] * x[k]
