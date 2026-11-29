# Potra and Rheinboldt boundary value problem: V-1064 Problem 80, test25.for NEXT = 80.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_potra_rheinboldt_bvp_model end
function lv25_potra_rheinboldt_bvp_recipe end
function lv25_potra_rheinboldt_bvp_args end
# The size the reference uses for a requested N (TIUS25).
lv25_potra_rheinboldt_bvp_size(N) = (N >= 10 || throw(ArgumentError("N must be at least 10")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_potra_rheinboldt_bvp_round(N) = (N = max(N, 10); N - mod(N, 2))
# x_i = x_{M+i} = s(1-s), s = 2i/(N+2), M = N/2.
@inline function lv25_potra_rheinboldt_bvp_start((k, n))
    i = k <= n ÷ 2 ? k : k - n ÷ 2
    s = i * (2.0 / (n + 2))
    return s * (1 - s)
end
# Residual k of the first half (u = x_1..x_M, o = x_{M+k}) and of the second
# half (v = x_{M+1}..x_N, o = x_{k-M}); xl, xr are the neighbours, 0 at the ends.
# h = 1/(M+1).
@inline lv25_potra_rheinboldt_bvp_u(xk, xl, xr, xo, h) = (2 * xk - xl - xr + h^2 * (xk^2 + xk + 0.1 * xo^2 - 1.2))^2 / 2
@inline lv25_potra_rheinboldt_bvp_v(xk, xl, xr, xo, h) = (2 * xk - xl - xr + h^2 * (0.2 * xo^2 + xk^2 + 2 * xk - 0.6))^2 / 2
