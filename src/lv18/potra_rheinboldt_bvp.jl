# Potra-Rheinboldt boundary value problem (only in test18.for, not in V-767): test18.for NEXT = 42.
# Two coupled discretized equations: unknowns 1..n1 and n1+1..N, n1 = N ÷ 2,
# h = 1 / (n1 + 1); all boundary values are 0.
# test18.for has no lower bound on N here; for N < 4 its cases overlap, so N >= 4.
# For odd N it leaves x[N] of the starting point unset; here it is 0.

function lv18_potra_rheinboldt_bvp_model end
function lv18_potra_rheinboldt_bvp_recipe end
function lv18_potra_rheinboldt_bvp_args end
lv18_potra_rheinboldt_bvp_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_potra_rheinboldt_bvp_round(N) = (N = max(N, 4); N)
@inline function lv18_potra_rheinboldt_bvp_start(i, N)
    n1 = N ÷ 2
    i > 2n1 && return 0.0
    s = mod1(i, n1) * (2 / (N + 2))
    return s * (1 - s)
end
lv18_potra_rheinboldt_bvp_x0(N) = [lv18_potra_rheinboldt_bvp_start(i, N) for i in 1:N]
@inline lv18_potra_rheinboldt_bvp_center(x, k) = 2 * x[k]
# The source h^2 S2 of the first (k <= n1) and the second (k > n1) equation.
@inline lv18_potra_rheinboldt_bvp_first(x, k, n1, h) = h^2 * (x[k]^2 + x[k] + 0.1 * x[n1+k]^2 - 1.2)
@inline lv18_potra_rheinboldt_bvp_second(x, k, n1, h) = h^2 * (0.2 * x[k-n1]^2 + x[k]^2 + 2 * x[k] - 0.6)
@inline lv18_potra_rheinboldt_bvp_west(x, k) = -x[k-1]
@inline lv18_potra_rheinboldt_bvp_east(x, k) = -x[k+1]
