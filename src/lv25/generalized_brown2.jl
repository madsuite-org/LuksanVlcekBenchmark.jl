# Generalization of the Brown function 2: V-1064 Problem 13, test25.for NEXT = 13.

function lv25_generalized_brown2_model end
function lv25_generalized_brown2_recipe end
function lv25_generalized_brown2_args end
# The size the reference uses for a requested N (TIUS25).
lv25_generalized_brown2_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_brown2_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_generalized_brown2_start(i) = isodd(i) ? -1.0 : 1.0
@inline lv25_generalized_brown2_objective(x, j) =
    (x[j-1]^2)^(x[j]^2 + 1) + (x[j]^2)^(x[j-1]^2 + 1)
