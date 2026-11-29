# Allgower and Georg boundary value problem: V-1064 Problem 79, test25.for NEXT = 79.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_allgower_georg_bvp_model end
function lv25_allgower_georg_bvp_recipe end
function lv25_allgower_georg_bvp_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N; N = 1 is a separate residual in TFFU25.
lv25_allgower_georg_bvp_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_allgower_georg_bvp_round(N) = (N = max(N, 1); N)
const lv25_allgower_georg_bvp_a = -9.0e-3
const lv25_allgower_georg_bvp_b = 1.0e-3
# The source carries +CA = 0.3 where t_k = a + k h <= 0 and -CB = -0.3 elsewhere,
# h = (b-a)/(N+1) rounded as in the Fortran.  t_1 <= 0 always; the interior
# rows 2:split(N) have t_k <= 0, and `_clast` is the constant of row N.
lv25_allgower_georg_bvp_t(k, N) =
    lv25_allgower_georg_bvp_a + k * ((lv25_allgower_georg_bvp_b - lv25_allgower_georg_bvp_a) / (N + 1))
lv25_allgower_georg_bvp_split(N) = min(count(k -> lv25_allgower_georg_bvp_t(k, N) <= 0, 1:N), N - 1)
lv25_allgower_georg_bvp_clast(N) = lv25_allgower_georg_bvp_t(N, N) <= 0 ? 0.3 : -0.3
# h2 = h^2, n1 = N + 1 (s = k/(N+1)), c = ±0.3; u = 25 s + x_k (AL = 0, BE = 25).
@inline lv25_allgower_georg_bvp_ff(x, n1, c, k) =
    0.3 * exp(20 * (25 * (k / n1) + x[k] - 25)) - 0.3 * exp(20 * (0 - (25 * (k / n1) + x[k]))) + c
@inline lv25_allgower_georg_bvp_single(x, h2, n1, c, k) = (2 * x[k] - 25 + h2 * lv25_allgower_georg_bvp_ff(x, n1, c, k))^2 / 2
@inline lv25_allgower_georg_bvp_first(x, h2, n1, c, k) = (2 * x[k] - x[k+1] + h2 * lv25_allgower_georg_bvp_ff(x, n1, c, k))^2 / 2
@inline lv25_allgower_georg_bvp_mid(x, h2, n1, c, k) =
    (-x[k-1] + 2 * x[k] - x[k+1] + h2 * lv25_allgower_georg_bvp_ff(x, n1, c, k))^2 / 2
@inline lv25_allgower_georg_bvp_last(x, h2, n1, c, k) = (-x[k-1] + 2 * x[k] - 25 + h2 * lv25_allgower_georg_bvp_ff(x, n1, c, k))^2 / 2
