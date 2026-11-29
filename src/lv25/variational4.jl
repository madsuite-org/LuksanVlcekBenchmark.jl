# Variational problem 4: V-1064 Problem 20, test25.for NEXT = 20.

function lv25_variational4_model end
function lv25_variational4_recipe end
function lv25_variational4_args end
# The size the reference uses for a requested N (TIUS25).
lv25_variational4_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_variational4_round(N) = (N = max(N, 3); N)
@inline lv25_variational4_start(i, N) = 1.0 / (N + 1) * i
@inline lv25_variational4_start(t::Tuple) = lv25_variational4_start(t...)
# h = 1/(N+1).
@inline lv25_variational4_objective_first(x, j, h) =
    (x[j]^2 / 2 / h - h) + (x[j+1]^2 / 4 / h - h) * exp(-2 * x[j]^2)
@inline lv25_variational4_objective_last(x, j, h) =
    (x[j]^2 / 2 / h - h) * exp(-2.0) + (x[j-1]^2 / 4 / h - h) * exp(-2 * x[j]^2)
@inline lv25_variational4_objective(x, j, h) =
    ((x[j+1] - x[j-1])^2 / 4 / h - h) * exp(-2 * x[j]^2)
