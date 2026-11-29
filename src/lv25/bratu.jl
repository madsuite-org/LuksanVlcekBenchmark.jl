# Bratu problem: V-1064 Problem 62, test25.for NEXT = 62.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_bratu_model end
function lv25_bratu_recipe end
function lv25_bratu_args end
# The size the reference uses for a requested N (TIUS25).
lv25_bratu_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_bratu_side(N) = isqrt(N)
# TIUS25 sets PAR = 6.8/(M+1)^2 with M its INTEGER ARGUMENT, not the grid side:
# on entry M still holds what the previous call left there.  The reference
# driver calls NEXT = 61 (swirling flow) just before at the same requested N,
# which leaves M = 15 (N/2) - 25 (its Hessian pattern size).  That value is
# reproduced here, computed from the adjusted N (equal to the requested N when
# that is a perfect square, as in the reference runs N = 64, 100).
lv25_bratu_par(N) = 6.8 / (15 * (N ÷ 2) - 24)^2
# Residual at grid point (i, j); fw, fe, fs, fn are 1 where the west, east,
# south, north neighbour is a variable and 0 on the boundary (value 0).
@inline function lv25_bratu_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    return (4 * x[k] - p * exp(x[k]) - fw * x[k-fw] - fe * x[k+fe] - fs * x[k-fs*m] - fn * x[k+fn*m])^2 / 2
end
