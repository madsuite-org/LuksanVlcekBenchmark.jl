# Porous medium problem: V-1064 Problem 65, test25.for NEXT = 65.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_porous_medium_model end
function lv25_porous_medium_recipe end
function lv25_porous_medium_args end
# The size the reference uses for a requested N (TIUS25).
lv25_porous_medium_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_porous_medium_side(N) = isqrt(N)
# TIUS25 sets x = 1 - i j/(M+1)^2 with M its INTEGER ARGUMENT, not the grid
# side: on entry M still holds what the previous call left there.  The
# reference driver calls NEXT = 64 just before at the same N, which leaves
# M = 7 m^2 - 10 m + 2 (its Hessian pattern size, m the grid side); that value
# is reproduced here.
@inline function lv25_porous_medium_start((k, n))
    m = isqrt(n)
    i = (k - 1) % m + 1
    j = (k - 1) ÷ m + 1
    return 1 - i * j / (7 * m^2 - 10 * m + 3)^2
end
# Residual at grid point (i, j), p = PAR = 50/(M+1).  fw, fe, fs, fn are 1
# where the neighbour is a variable; on the boundary its value is 1 (west,
# south) or 0 (east, north).  The corner (1, 1) adds -PAR/(M+1).
@inline function lv25_porous_medium_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    w = fw * x[k-fw] + (1 - fw)
    e = fe * x[k+fe]
    s = fs * x[k-fs*m] + (1 - fs)
    n = fn * x[k+fn*m]
    return (8 * x[k]^2 - 2 * x[k] * (e + w) - (e - w)^2 / 2 - 3 * x[k]^2 * (e - w) * p / 2 -
            2 * x[k] * (n + s) - (n - s)^2 / 2 - (1 - fw) * (1 - fs) * p / (m + 1))^2 / 2
end
