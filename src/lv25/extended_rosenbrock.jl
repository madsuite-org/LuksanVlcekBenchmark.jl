# Extended Rosenbrock function (sum of squares): V-1064 Problem 23, test25.for NEXT = 23.

function lv25_extended_rosenbrock_model end
function lv25_extended_rosenbrock_recipe end
function lv25_extended_rosenbrock_args end
# The size the reference uses for a requested N (TIUS25).
lv25_extended_rosenbrock_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_rosenbrock_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_extended_rosenbrock_start(i) = isodd(i) ? -1.2 : 1.0
# Residuals 2i-1 and 2i, i = 1, …, N/2; the objective is half their sum of squares.
@inline lv25_extended_rosenbrock_objective(x, i) =
    (10 * (x[2i] - x[2i-1]^2))^2 / 2 + (1 - x[2i-1])^2 / 2
