# Chained Rosenbrock function: V-1064 Problem 1, test25.for NEXT = 1.

function lv25_chained_rosenbrock_model end
function lv25_chained_rosenbrock_recipe end
function lv25_chained_rosenbrock_args end
# The size the reference uses for a requested N (TIUS25).
lv25_chained_rosenbrock_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_rosenbrock_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_chained_rosenbrock_start(i) = isodd(i) ? -1.2 : 1.0
@inline lv25_chained_rosenbrock_objective(x, j) = 100 * (x[j-1]^2 - x[j])^2 + (x[j-1] - 1)^2
