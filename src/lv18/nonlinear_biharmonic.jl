# Nonlinear biharmonic problem: V-767 Problem 4.29, test18.for NEXT = 29.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.

function lv18_nonlinear_biharmonic_model end
function lv18_nonlinear_biharmonic_recipe end
function lv18_nonlinear_biharmonic_args end
lv18_nonlinear_biharmonic_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_nonlinear_biharmonic_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_nonlinear_biharmonic_side(N) = isqrt(N)
@inline lv18_nonlinear_biharmonic_par(M) = 500 / (M + 2)^4
@inline lv18_nonlinear_biharmonic_center(x, k, par) = 20 * x[k] - par * max(0, x[k])
# The load -SIGN(par, i/(M+2) - 1/2): +par for i < (M + 3) ÷ 2, -par from there on.
@inline lv18_nonlinear_biharmonic_load(x, k, s) = 0 * x[k] + s
# One stencil term a * x[k + d], present when k + d is in the grid.
@inline lv18_nonlinear_biharmonic_term(x, k, d, a) = a * x[k+d]
# The 13-point stencil as (offset in i, offset in j, coefficient); the centre is above.
const lv18_nonlinear_biharmonic_stencil = (
    (0, -2, 1), (-1, -1, 2), (0, -1, -8), (1, -1, 2), (-2, 0, 1), (-1, 0, -8),
    (1, 0, -8), (2, 0, 1), (-1, 1, 2), (0, 1, -8), (1, 1, 2), (0, 2, 1),
)
