# Swirling flow: V-1064 Problem 61, test25.for NEXT = 61.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_swirling_flow_model end
function lv25_swirling_flow_recipe end
function lv25_swirling_flow_args end
# The size the reference uses for a requested N (TIUS25).
lv25_swirling_flow_size(N) = (N >= 10 || throw(ArgumentError("N must be at least 10")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_swirling_flow_round(N) = (N = max(N, 10); N - mod(N, 2))
const lv25_swirling_flow_par = 500.0
# Variables f = x_1..x_M and g = x_{M+1}..x_N, M = N/2.
@inline function lv25_swirling_flow_start((k, n))
    M = n ÷ 2
    return k <= M ? (k / (M + 1) - 0.5)^2 : (k - M) / (M + 1) - 0.5
end
# Residual for f_k from f_{k-2..k+2}, g_{k-1..k+1} (0 outside 1:M); the
# boundary adds c = 1 to g_{k+1} - g_{k-1} at k = 1 and k = M.  p = PAR, h = 1/(M+1).
@inline lv25_swirling_flow_f(fk, fm2, fm1, fp1, fp2, gk, gm1, gp1, c, p, h) =
    (6 * fk - 4 * fm1 + fm2 + fp2 - 4 * fp1 +
     p * h * (fk * (2 * fm1 - fm2 + fp2 - 2 * fp1) + gk * (gp1 - gm1 + c) * h^2) / 2)^2 / 2
# Residual for g_j from g_{j-1..j+1}, f_{j-1..j+1} (0 outside 1:M); c = 1 at j = 1 and j = M.
@inline lv25_swirling_flow_g(gk, gm1, gp1, fj, fm1, fp1, c, p, h) =
    (-2 * gk + gm1 + gp1 + p * h * (gk * (fp1 - fm1) + fj * (gp1 - gm1 + c)) / 2)^2 / 2
