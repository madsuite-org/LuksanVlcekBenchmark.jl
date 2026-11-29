# Extended Powell singular function (sum of squares): V-1064 Problem 24, test25.for NEXT = 24.

function lv25_extended_powell_singular_model end
function lv25_extended_powell_singular_recipe end
function lv25_extended_powell_singular_args end
# The size the reference uses for a requested N (TIUS25).
lv25_extended_powell_singular_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_powell_singular_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv25_extended_powell_singular_start(i) =
    mod(i, 4) == 1 ? 3.0 : mod(i, 4) == 2 ? -1.0 : mod(i, 4) == 3 ? 0.0 : 1.0
# Residuals 4i-3, …, 4i, i = 1, …, N/4, with the Fortran's sqrt(5) and
# sqrt(10) literals; the objective is half their sum of squares.
@inline lv25_extended_powell_singular_objective(x, i) =
    (x[4i-3] + 10 * x[4i-2])^2 / 2 + (2.23606797749979 * (x[4i-1] - x[4i]))^2 / 2 +
    ((x[4i-2] - 2 * x[4i-1])^2)^2 / 2 + (3.16227766016838 * (x[4i-3] - x[4i])^2)^2 / 2
