# Problem 81 (unnamed in V-1064): V-1064 Problem 81, test25.for NEXT = 81.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_p81_model end
function lv25_p81_recipe end
function lv25_p81_args end
# The size the reference uses for a requested N (TIUS25).
lv25_p81_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_p81_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_p81_side(N) = isqrt(N)
# Residual at grid point (i, j), h = 1/(M+1); fw, fe, fs, fn are 1 where the
# neighbour is a variable and 0 on the boundary (value 0).
@inline function lv25_p81_obj(x, m, i, j, h, fw, fe, fs, fn)
    k = i + (j - 1) * m
    return (4 * x[k] - fw * x[k-fw] - fe * x[k+fe] - fs * x[k-fs*m] - fn * x[k+fn*m] + h^2 * exp(x[k]))^2 / 2
end
