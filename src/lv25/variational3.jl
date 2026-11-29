# Variational problem 3: V-1064 Problem 19, test25.for NEXT = 19.

function lv25_variational3_model end
function lv25_variational3_recipe end
function lv25_variational3_args end
# The size the reference uses for a requested N (TIUS25).
lv25_variational3_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_variational3_round(N) = (N = max(N, 3); N)
@inline lv25_variational3_start(i, N) = (exp(2.0) / (N + 1) * i + 1) / 3
@inline lv25_variational3_start(t::Tuple) = lv25_variational3_start(t...)
# h = 1/(N+1).  End terms j = 1, N with k their one neighbour (2, N-1) and
# boundary value r (1/3 at j = 1, e^2/3 at j = N).
@inline lv25_variational3_objective_end(x, j, k, h, r) =
    (x[j] - r)^2 / 2 / h + 7 * r^2 + (x[k] - r)^2 / 4 / h + h * (x[j]^2 + 2 * x[j] * exp(2 * j * h))
@inline lv25_variational3_objective(x, j, h) =
    (x[j+1] - x[j-1])^2 / 4 / h + h * (x[j]^2 + 2 * x[j] * exp(2 * j * h))
