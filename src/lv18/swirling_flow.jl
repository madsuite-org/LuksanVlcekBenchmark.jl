# Swirling flow between disks: V-767 Problem 4.23, test18.for NEXT = 23.
# The equations F(x) = 0, one per variable, with M = N/2, p = 500 and
# h = 1/(M+1). Variables x[1:M] are f, x[M+1:N] are g. In the f equations the
# boundary values are f = 0 beyond both ends and g[0] = -1, g[M+1] = 1. In the
# g equations the boundary values g[0] = -1, g[M+1] = 1 enter only the
# coupling term, not the second difference (as in test18.for).

function lv18_swirling_flow_model end
function lv18_swirling_flow_recipe end
function lv18_swirling_flow_args end
lv18_swirling_flow_size(N) = (N >= 10 || throw(ArgumentError("N must be at least 10")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_swirling_flow_round(N) = (N = max(N, 10); N - mod(N, 2))
@inline function lv18_swirling_flow_start(i, N)
    M = N ÷ 2
    return i <= M ? (i / (M + 1) - 0.5)^2 : (i - M) / (M + 1) - 0.5
end
lv18_swirling_flow_start_values(N) = [lv18_swirling_flow_start(i, N) for i in 1:N]
const lv18_swirling_flow_p = 500.0
# f equation in terms of f[k-2], ..., f[k+2] and g[k-1], g[k], g[k+1].
@inline lv18_swirling_flow_fstencil(fm2, fm1, f, fp1, fp2, gm1, g, gp1, p, h) =
    6 * f - 4 * fm1 + fm2 + fp2 - 4 * fp1 +
    p * h * (f * (2 * fm1 - fm2 + fp2 - 2 * fp1) + g * (gp1 - gm1) * h^2) / 2
# g equation: gm1, gp1 enter the second difference, bm1, bp1 the coupling term.
@inline lv18_swirling_flow_gstencil(gm1, g, gp1, fm1, f, fp1, bm1, bp1, p, h) =
    -2 * g + gm1 + gp1 + p * h * (g * (fp1 - fm1) + f * (bp1 - bm1)) / 2
@inline lv18_swirling_flow_f1(x, m, p, h) =
    lv18_swirling_flow_fstencil(0, 0, x[1], x[2], x[3], -1, x[m+1], x[m+2], p, h)
@inline lv18_swirling_flow_f2(x, m, p, h) =
    lv18_swirling_flow_fstencil(0, x[1], x[2], x[3], x[4], x[m+1], x[m+2], x[m+3], p, h)
@inline lv18_swirling_flow_fmiddle(x, k, m, p, h) =
    lv18_swirling_flow_fstencil(x[k-2], x[k-1], x[k], x[k+1], x[k+2], x[m+k-1], x[m+k], x[m+k+1], p, h)
@inline lv18_swirling_flow_fpenultimate(x, m, p, h) =
    lv18_swirling_flow_fstencil(x[m-3], x[m-2], x[m-1], x[m], 0, x[2m-2], x[2m-1], x[2m], p, h)
@inline lv18_swirling_flow_flast(x, m, p, h) =
    lv18_swirling_flow_fstencil(x[m-2], x[m-1], x[m], 0, 0, x[2m-1], x[2m], 1, p, h)
@inline lv18_swirling_flow_g1(x, m, p, h) =
    lv18_swirling_flow_gstencil(0, x[m+1], x[m+2], 0, x[1], x[2], -1, x[m+2], p, h)
@inline lv18_swirling_flow_gmiddle(x, j, m, p, h) =
    lv18_swirling_flow_gstencil(x[m+j-1], x[m+j], x[m+j+1], x[j-1], x[j], x[j+1], x[m+j-1], x[m+j+1], p, h)
@inline lv18_swirling_flow_glast(x, m, p, h) =
    lv18_swirling_flow_gstencil(x[2m-1], x[2m], 0, x[m-1], x[m], 0, x[2m-1], 1, p, h)
