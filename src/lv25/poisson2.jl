# Poisson problem 2: V-1064 Problem 64, test25.for NEXT = 64.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_poisson2_model end
function lv25_poisson2_recipe end
function lv25_poisson2_args end
# The size the reference uses for a requested N (TIUS25).
lv25_poisson2_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_poisson2_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_poisson2_side(N) = isqrt(N)
const lv25_poisson2_pi = 3.14159265358979323846
# Residual at grid point (i, j), p = PAR = 1/(M+1)^2; fw, fe, fs, fn are 1
# where the neighbour is a variable and 0 on the boundary (value 0).
@inline function lv25_poisson2_obj(x, m, i, j, p, fw, fe, fs, fn)
    k = i + (j - 1) * m
    w = fw * x[k-fw]
    e = fe * x[k+fe]
    s = fs * x[k-fs*m]
    n = fn * x[k+fn*m]
    pi = lv25_poisson2_pi
    return (4 * x[k] - p * sin(2 * pi * x[k]) - 1.0e4 * ((i / (m + 1) - 0.25)^2 + (j / (m + 1) - 0.75)^2) * p -
            e - w - p * sin(pi * (e - w) * (m + 1)) - n - s - p * sin(pi * (n - s) * (m + 1)))^2 / 2
end
