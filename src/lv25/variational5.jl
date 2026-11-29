# Variational problem 5: V-1064 Problem 21, test25.for NEXT = 21.

function lv25_variational5_model end
function lv25_variational5_recipe end
function lv25_variational5_args end
# The size the reference uses for a requested N (TIUS25).
lv25_variational5_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_variational5_round(N) = (N = max(N, 3); N)
@inline lv25_variational5_start(i, N) = 1.0 / (N + 1) * i + 1
@inline lv25_variational5_start(t::Tuple) = lv25_variational5_start(t...)
@inline lv25_variational5_g(a) = a * atan(a) - log(sqrt(1 + a^2))
# h = 1/(N+1).
@inline function lv25_variational5_objective_first(x, j, h)
    a = (x[j+1] - 1) / 2 / h
    b = (x[j] - 1) / h
    return h * (x[j]^2 + lv25_variational5_g(a)) + h / 2 * (1 + lv25_variational5_g(b))
end
@inline function lv25_variational5_objective_last(x, j, h)
    a = (2 - x[j-1]) / 2 / h
    b = (2 - x[j]) / h
    return h * (x[j]^2 + lv25_variational5_g(a)) + h / 2 * (4 + lv25_variational5_g(b))
end
@inline lv25_variational5_objective(x, j, h) =
    h * (x[j]^2 + lv25_variational5_g((x[j+1] - x[j-1]) / 2 / h))
