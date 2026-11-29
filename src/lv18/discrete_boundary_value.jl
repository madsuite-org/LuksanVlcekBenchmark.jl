# Discrete boundary value problem: V-767 Problem 4.19, test18.for NEXT = 19.
# The equations F(x) = 0, one per variable, with mesh width h = 1/(N+1).

function lv18_discrete_boundary_value_model end
function lv18_discrete_boundary_value_recipe end
function lv18_discrete_boundary_value_args end
lv18_discrete_boundary_value_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_discrete_boundary_value_round(N) = (N = max(N, 3); N)
@inline function lv18_discrete_boundary_value_start(i, N)
    t = i / (N + 1)
    return t * (t - 1)
end
lv18_discrete_boundary_value_start_values(N) = [lv18_discrete_boundary_value_start(i, N) for i in 1:N]
@inline lv18_discrete_boundary_value_core(x, k, h) = 2 * x[k] + h^2 * (x[k] + k * h + 1)^3 / 2
@inline lv18_discrete_boundary_value_first(x, h) = lv18_discrete_boundary_value_core(x, 1, h) - x[2]
@inline lv18_discrete_boundary_value_middle(x, k, h) = lv18_discrete_boundary_value_core(x, k, h) - x[k-1] - x[k+1]
@inline lv18_discrete_boundary_value_last(x, n, h) = lv18_discrete_boundary_value_core(x, n, h) - x[n-1]
