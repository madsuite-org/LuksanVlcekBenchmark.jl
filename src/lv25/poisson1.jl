# Poisson problem 1: V-1064 Problem 63, test25.for NEXT = 63.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_poisson1_model end
function lv25_poisson1_recipe end
function lv25_poisson1_args end
# The size the reference uses for a requested N (TIUS25).
lv25_poisson1_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_poisson1_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_poisson1_side(N) = isqrt(N)
# Residual at grid point (i, j), p = PAR = 1/(M+1)^2.  fw, fe, fs, fn are 1
# where the neighbour is a variable; on the boundary its value is 1 (west,
# south), 2 - exp(j/(M+1)) (east), 2 - exp(i/(M+1)) (north).
@inline function lv25_poisson1_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    w = fw * x[k-fw] + (1 - fw)
    e = fe * x[k+fe] + (1 - fe) * (2 - exp(j / (m + 1)))
    s = fs * x[k-fs*m] + (1 - fs)
    n = fn * x[k+fn*m] + (1 - fn) * (2 - exp(i / (m + 1)))
    return (4 * x[k] + p * x[k]^3 / (1 + p * i^2 + p * j^2) - w - e - s - n)^2 / 2
end
