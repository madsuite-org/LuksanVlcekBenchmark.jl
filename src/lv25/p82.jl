# Problem 82 (unnamed in V-1064): V-1064 Problem 82, test25.for NEXT = 82.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_p82_model end
function lv25_p82_recipe end
function lv25_p82_args end
# The size the reference uses for a requested N (TIUS25).
lv25_p82_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_p82_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_p82_side(N) = isqrt(N)
# Residual at grid point (i, j), h = 1/(M+1).  fw, fe, fs, fn are 1 where
# the neighbour is a variable; on the boundary its value is 12/(t+1)^2 (west:
# t = j h, south: t = i h) or 12/(t+2)^2 (east: t = j h, north: t = i h).
@inline function lv25_p82_obj(x, m, i, j, h, fw, fe, fs, fn)
    k = i + (j - 1) * m
    w = fw * x[k-fw] + (1 - fw) * (12 / (j * h + 1)^2)
    e = fe * x[k+fe] + (1 - fe) * (12 / (j * h + 2)^2)
    s = fs * x[k-fs*m] + (1 - fs) * (12 / (i * h + 1)^2)
    n = fn * x[k+fn*m] + (1 - fn) * (12 / (i * h + 2)^2)
    return (4 * x[k] - w - e - s - n + h^2 * x[k]^2)^2 / 2
end
