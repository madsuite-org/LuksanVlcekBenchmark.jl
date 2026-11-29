# Driven cavity problem: V-767 Problem 4.30, test18.for NEXT = 30.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.
#
# Which neighbours enter an equation depends on how close (i, j) is to the
# boundary.  Each of i and j falls in one of five classes, passed as `Val(c)`:
# 1 (first), 2 (second), 3 (interior), 4 (second to last), 5 (last); the
# class is static, so a recipe gets one generator per pair of classes.

function lv18_driven_cavity_model end
function lv18_driven_cavity_recipe end
function lv18_driven_cavity_args end
lv18_driven_cavity_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_driven_cavity_round(N) = (N = max(N, 16); isqrt(N)^2)
lv18_driven_cavity_side(N) = isqrt(N)
const lv18_driven_cavity_par = 500.0
@inline lv18_driven_cavity_h(M) = 0.5 / (M + 2)
@inline lv18_driven_cavity_class(i, M) = i == 1 ? 1 : i == 2 ? 2 : i == M - 1 ? 4 : i == M ? 5 : 3
@inline lv18_driven_cavity_center(x, k) = 20 * x[k]
# Everything but the centre, for i in class `ci` and j in class `cj`; `q` = par / 4.
@inline function lv18_driven_cavity_rest(x, k, M, h, q, ::Val{ci}, ::Val{cj}) where {ci, cj}
    im1, im2, ip1, ip2 = ci > 1, ci > 2, ci < 5, ci < 4
    jm1, jm2, jp1, jp2 = cj > 1, cj > 2, cj < 5, cj < 4
    jlast, jnext = cj == 5, cj == 4
    # The biharmonic stencil and the boundary values of the stream function.
    f = (jm2 ? x[k-M-M] : 0) +
        (jm1 && im1 ? 2 * x[k-M-1] : 0) + (jm1 ? -8 * x[k-M] : 0) + (jm1 && ip1 ? 2 * x[k-M+1] : 0) +
        (im2 ? x[k-2] : 0) + (im1 ? -8 * x[k-1] : 0) + (ip1 ? -8 * x[k+1] : 0) + (ip2 ? x[k+2] : 0) +
        (jp1 && im1 ? 2 * x[k+M-1] : 0) + (jp1 ? -8 * x[k+M] : 0) + (jp1 && ip1 ? 2 * x[k+M+1] : 0) +
        (jp2 ? x[k+M+M] : 0)
    if jlast
        f += (im1 ? -2 * h : 0) + 8 * h + (ip1 ? -2 * h : 0) + h
    end
    if jnext
        f += -h
    end
    # The convection term q (A1 A3 - A2 A4).
    a1 = (jm1 ? -x[k-M] : 0) + (jp1 ? x[k+M] : 0) + (jlast ? -h : 0)
    a2 = (im1 ? -x[k-1] : 0) + (ip1 ? x[k+1] : 0)
    a3 = (jm1 && im1 ? x[k-M-1] : 0) + (jm1 && ip1 ? -x[k-M+1] : 0) +
         (im2 ? x[k-2] : 0) + (im1 ? -4 * x[k-1] : 0) + (ip1 ? 4 * x[k+1] : 0) + (ip2 ? -x[k+2] : 0) +
         (jp1 && im1 ? x[k+M-1] : 0) + (jp1 && ip1 ? -x[k+M+1] : 0) +
         (jlast ? (im1 ? -h : 0) + (ip1 ? h : 0) : 0)
    a4 = (jm2 ? x[k-M-M] : 0) + (jm1 && im1 ? x[k-M-1] : 0) + (jm1 ? -4 * x[k-M] : 0) +
         (jm1 && ip1 ? x[k-M+1] : 0) + (jp1 && im1 ? -x[k+M-1] : 0) + (jp1 ? 4 * x[k+M] : 0) +
         (jp1 && ip1 ? -x[k+M+1] : 0) + (jp2 ? -x[k+M+M] : 0) +
         (jlast ? (im1 ? h : 0) - 4 * h + (ip1 ? h : 0) - h : 0) + (jnext ? h : 0)
    return f + q * (a1 * a3 - a2 * a4)
end
