# Variational problem 1: V-1064 Problem 17, test25.for NEXT = 17.

function lv25_variational1_model end
function lv25_variational1_recipe end
function lv25_variational1_args end
# The size the reference uses for a requested N (TIUS25).
lv25_variational1_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_variational1_round(N) = (N = max(N, 3); N)
@inline lv25_variational1_start(i, N) = Float64(i) * Float64(N + 1 - i) * (1.0 / (N + 1))^2
@inline lv25_variational1_start(t::Tuple) = lv25_variational1_start(t...)
# h = 1/(N+1).  End terms j = 1, N with k their one neighbour (2, N-1).
@inline lv25_variational1_objective_end(x, j, k, h) =
    x[j]^2 / 4 / h + x[k]^2 / 8 / h + h * (exp(x[j]) - 1)
@inline lv25_variational1_objective(x, j, h) =
    (x[j+1] - x[j-1])^2 / 8 / h + h * (exp(x[j]) - 1)
