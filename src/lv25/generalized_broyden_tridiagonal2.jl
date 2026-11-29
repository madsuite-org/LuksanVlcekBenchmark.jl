# Generalized Broyden tridiagonal function (sum of squares): V-1064 Problem 27,
# test25.for NEXT = 27.

function lv25_generalized_broyden_tridiagonal2_model end
function lv25_generalized_broyden_tridiagonal2_recipe end
function lv25_generalized_broyden_tridiagonal2_args end
# The size the reference uses for a requested N (TIUS25).
lv25_generalized_broyden_tridiagonal2_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_generalized_broyden_tridiagonal2_round(N) = (N = max(N, 3); N)
# The residuals of Problem 5 (generalized_broyden_tridiagonal.jl), squared and halved.
@inline lv25_generalized_broyden_tridiagonal2_objective(x, j, lo, hi) =
    lv25_generalized_broyden_tridiagonal_residual(x, j, lo, hi)^2 / 2
