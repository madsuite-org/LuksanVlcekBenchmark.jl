# Ascher-Russel boundary value problem (only in test18.for, not in V-767): test18.for NEXT = 40.
# h = 1 / (N + 1), t = 2 h^2; the boundary value 1/2 enters equation N.

function lv18_ascher_russel_bvp_model end
function lv18_ascher_russel_bvp_recipe end
function lv18_ascher_russel_bvp_args end
lv18_ascher_russel_bvp_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_ascher_russel_bvp_round(N) = (N = max(N, 3); N)
@inline lv18_ascher_russel_bvp_first(x, h, t) = 2 * x[1] - x[2] - t * x[1]^2 - h * x[2]
@inline lv18_ascher_russel_bvp_middle(x, k, h, t) =
    -x[k-1] + 2 * x[k] - x[k+1] - t * x[k]^2 - h * (x[k+1] - x[k-1])
@inline lv18_ascher_russel_bvp_last(x, n, h, t) =
    -x[n-1] + 2 * x[n] - 0.5 - t * x[n]^2 - h * (0.5 - x[n-1])
