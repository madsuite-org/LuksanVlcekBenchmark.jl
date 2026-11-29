# Generalization of the Brown function 1: V-1064 Problem 12, test25.for NEXT = 12.

function lv25_generalized_brown1_model end
function lv25_generalized_brown1_recipe end
function lv25_generalized_brown1_args end
# The size the reference uses for a requested N (TIUS25).
lv25_generalized_brown1_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_brown1_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_generalized_brown1_start(i) = isodd(i) ? 0.0 : -1.0
@inline lv25_generalized_brown1_objective(x, j) =
    (x[j-1] - 3)^2 + (x[j-1] - x[j])^2 + exp(20 * (x[j-1] - x[j]))
