# Problem 201 (unnamed in V-1064): V-1064 Problem 26, test25.for NEXT = 26.
# TIUS25 checks no minimum size here; N = 1 is the smallest that makes sense.

function lv25_problem201_model end
function lv25_problem201_recipe end
function lv25_problem201_args end
# The size the reference uses for a requested N (TIUS25).
lv25_problem201_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem201_round(N) = (N = max(N, 1); N)
@inline lv25_problem201_start(i, N) = i < N ? -1.2 : -1.0
@inline lv25_problem201_start(t::Tuple) = lv25_problem201_start(t...)
# Half the sum of squares of the residuals 1 - x[1] and
# 10 (k-1) (x[k] - x[k-1])^2, k = 2, …, N.
@inline lv25_problem201_objective_first(x) = (1 - x[1])^2 / 2
@inline lv25_problem201_objective(x, k) = (10 * (k - 1) * (x[k] - x[k-1])^2)^2 / 2
