# Convection-diffusion problem: V-1064 Problem 66, test25.for NEXT = 66.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_convection_diffusion_model end
function lv25_convection_diffusion_recipe end
function lv25_convection_diffusion_args end
# The size the reference uses for a requested N (TIUS25).
lv25_convection_diffusion_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_convection_diffusion_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_convection_diffusion_side(N) = isqrt(N)
# Residual at grid point (i, j), p = PAR = 1/(M+1); fw, fe, fs, fn are 1
# where the neighbour is a variable and 0 on the boundary (value 0).
@inline function lv25_convection_diffusion_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    w = fw * x[k-fw]
    e = fe * x[k+fe]
    s = fs * x[k-fs*m]
    n = fn * x[k+fn*m]
    a1 = p * i
    a2 = p * j
    return (4 * x[k] - 2000 * a1 * a2 * (1 - a1) * (1 - a2) * p^2 - w - e - s - n + 20 * p * (e - w + n - s) * x[k])^2 / 2
end
