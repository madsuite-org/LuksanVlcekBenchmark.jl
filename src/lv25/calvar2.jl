# Problem CALVAR2: V-1064 Problem 22, test25.for NEXT = 22.

function lv25_calvar2_model end
function lv25_calvar2_recipe end
function lv25_calvar2_args end
# The size the reference uses for a requested N (TIUS25).
lv25_calvar2_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_calvar2_round(N) = (N = max(N, 3); N)
@inline lv25_calvar2_start(i, N) = Float64(i) * Float64(N + 1 - i) * (1.0 / (N + 1))^2
@inline lv25_calvar2_start(t::Tuple) = lv25_calvar2_start(t...)
# h = 1/(N+1).
@inline lv25_calvar2_inner(x, j, a, h) = h * (100 * (x[j] - a^2)^2 + (1 - a)^2)
@inline lv25_calvar2_end(x, j, a, b, h) =
    lv25_calvar2_inner(x, j, a, h) + h / 2 * (100 * b^4 + (1 - b)^2)
@inline lv25_calvar2_objective_first(x, j, h) = lv25_calvar2_end(x, j, x[j+1] / 2 / h, x[j] / h, h)
@inline lv25_calvar2_objective_last(x, j, h) = lv25_calvar2_end(x, j, -x[j-1] / 2 / h, -x[j] / h, h)
@inline lv25_calvar2_objective(x, j, h) = lv25_calvar2_inner(x, j, (x[j+1] - x[j-1]) / 2 / h, h)
