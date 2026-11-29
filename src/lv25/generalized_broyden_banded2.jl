# Generalized Broyden banded function (sum of squares): V-1064 Problem 28,
# test25.for NEXT = 28.

function lv25_generalized_broyden_banded2_model end
function lv25_generalized_broyden_banded2_recipe end
function lv25_generalized_broyden_banded2_args end
# The size the reference uses for a requested N (TIUS25); 6 here, 7 in Problem 6.
lv25_generalized_broyden_banded2_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_broyden_banded2_round(N) = (N = max(N, 6); N)
# The residuals of Problem 6 (generalized_broyden_banded.jl), squared and halved.
@inline lv25_generalized_broyden_banded2_objective(x, j, lo, hi) =
    lv25_generalized_broyden_banded_residual(x, j, lo, hi)^2 / 2
