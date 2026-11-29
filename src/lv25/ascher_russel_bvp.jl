# Ascher and Russel boundary value problem: V-1064 Problem 78, test25.for NEXT = 78.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_ascher_russel_bvp_model end
function lv25_ascher_russel_bvp_recipe end
function lv25_ascher_russel_bvp_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N, but the first residual reads x_2, so N >= 2.
lv25_ascher_russel_bvp_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_ascher_russel_bvp_round(N) = (N = max(N, 2); N)
# h = 1/(N+1), t = 2h^2.
@inline lv25_ascher_russel_bvp_first(x, h) = (2 * x[1] - x[2] - 2 * h^2 * x[1]^2 - h * x[2])^2 / 2
@inline lv25_ascher_russel_bvp_mid(x, h, k) =
    (-x[k-1] + 2 * x[k] - x[k+1] - 2 * h^2 * x[k]^2 - h * (x[k+1] - x[k-1]))^2 / 2
@inline lv25_ascher_russel_bvp_last(x, h, n) =
    (-x[n-1] + 2 * x[n] - 0.5 - 2 * h^2 * x[n]^2 - h * (0.5 - x[n-1]))^2 / 2
