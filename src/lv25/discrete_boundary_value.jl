# Discrete boundary value problem: V-1064 Problem 14, test25.for NEXT = 14.

function lv25_discrete_boundary_value_model end
function lv25_discrete_boundary_value_recipe end
function lv25_discrete_boundary_value_args end
# The size the reference uses for a requested N (TIUS25).
lv25_discrete_boundary_value_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_discrete_boundary_value_round(N) = (N = max(N, 3); N)
@inline lv25_discrete_boundary_value_start(i, N) = (q = 1.0 / (N + 1) * i; q * (1 - q))
@inline lv25_discrete_boundary_value_start(t::Tuple) = lv25_discrete_boundary_value_start(t...)
# Residual j, h = 1/(N+1), q = h^2/2; `lo`/`hi` say whether x[j-1] / x[j+1] exist.
@inline function lv25_discrete_boundary_value_residual(x, j, h, q, lo, hi)
    a = 2 * x[j] + q * (x[j] + j * h + 1)^3
    lo && (a = a - x[j-1])
    hi && (a = a - x[j+1])
    return a
end
@inline lv25_discrete_boundary_value_objective(x, j, h, q, lo, hi) =
    lv25_discrete_boundary_value_residual(x, j, h, q, lo, hi)^2
