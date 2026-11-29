# Bratu problem: V-1064 Problem 62, test25.for NEXT = 62.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_bratu_model end
function lv25_bratu_recipe end
function lv25_bratu_args end
# The size the reference uses for a requested N (TIUS25).
lv25_bratu_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_bratu_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_bratu_side(N) = isqrt(N)
# PAR = 6.8/(m+1)^2 with m the grid side, as in TIUD25.  (TIUS25 divides by
# its integer argument M instead of the grid side MM, so its value depends on
# the previous call; test/reference/ uses TIUS25 with MM.)
lv25_bratu_par(N) = 6.8 / (isqrt(N) + 1)^2
# Residual at grid point (i, j); fw, fe, fs, fn are 1 where the west, east,
# south, north neighbour is a variable and 0 on the boundary (value 0).
@inline function lv25_bratu_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    return (4 * x[k] - p * exp(x[k]) - fw * x[k-fw] - fe * x[k+fe] - fs * x[k-fs*m] - fn * x[k+fn*m])^2 / 2
end
