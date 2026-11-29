# Modified discrete boundary value problem: V-1064 Problem 42, test25.for NEXT = 42.
# f = 1/2 sum of the N squared equations, h = 1/(N+1).

function lv25_modified_discrete_boundary_value_model end
function lv25_modified_discrete_boundary_value_recipe end
function lv25_modified_discrete_boundary_value_args end
lv25_modified_discrete_boundary_value_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_modified_discrete_boundary_value_round(N) = (N = max(N, 3); N)
# x[i] = t (t - 1), t = i/(N+1); the start depends on N, so it is a table built from N.
function lv25_modified_discrete_boundary_value_start(N)
    t = [i / (N + 1) for i in 1:N]
    return t .* (t .- 1)
end
# q = h^2/2 is passed in, so that a recipe keeps it in the model's number type.
@inline lv25_modified_discrete_boundary_value_core(x, k, h, q) = 2 * x[k] + q * (x[k] + k * h + 1)^3 + 1
@inline lv25_modified_discrete_boundary_value_first(x, h, q) =
    0.5 * (lv25_modified_discrete_boundary_value_core(x, 1, h, q) - x[2])^2
@inline lv25_modified_discrete_boundary_value_middle(x, k, h, q) =
    0.5 * (lv25_modified_discrete_boundary_value_core(x, k, h, q) - x[k-1] - x[k+1])^2
@inline lv25_modified_discrete_boundary_value_last(x, n, h, q) =
    0.5 * (lv25_modified_discrete_boundary_value_core(x, n, h, q) - x[n-1])^2
