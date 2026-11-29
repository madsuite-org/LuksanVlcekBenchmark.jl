# Nonlinear biharmonic problem: V-1064 Problem 67, test25.for NEXT = 67.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_nonlinear_biharmonic_model end
function lv25_nonlinear_biharmonic_recipe end
function lv25_nonlinear_biharmonic_args end
# The size the reference uses for a requested N (TIUS25).
lv25_nonlinear_biharmonic_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_nonlinear_biharmonic_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_nonlinear_biharmonic_side(N) = isqrt(N)
# Residual at grid point (i, j) of the 13-point stencil, p = PAR = 500/(M+2)^4.
# The flags are 1 where the neighbour two west, west, east, two east (fww, fw,
# fe, fee) and two south, south, north, two north (fss, fs, fn, fnn) is a
# variable, and 0 on the boundary (value 0).  max(0, x) = (x + |x|)/2, and
# SIGN(PAR, i/(M+2) - 1/2) = PAR sign(2(2i - M - 2) + 1) (+PAR at the tie).
@inline function lv25_nonlinear_biharmonic_obj(x, m, i, j, p, fww, fw, fe, fee, fss, fs, fn, fnn)
    k = i + (j - 1) * m
    v = fss * x[k-2*fss*m] + 2 * fs * fw * x[k-fw-fs*m] - 8 * fs * x[k-fs*m] + 2 * fs * fe * x[k+fe-fs*m] +
        fww * x[k-2*fww] - 8 * fw * x[k-fw] - 8 * fe * x[k+fe] + fee * x[k+2*fee] +
        2 * fn * fw * x[k-fw+fn*m] - 8 * fn * x[k+fn*m] + 2 * fn * fe * x[k+fe+fn*m] + fnn * x[k+2*fnn*m]
    return (20 * x[k] - p * (x[k] + abs(x[k])) / 2 - p * sign(2 * (2 * i - m - 2) + 1) + v)^2 / 2
end
# Every grid point with its neighbour flags, (i, j, fww, fw, fe, fee, fss, fs,
# fn, fnn), so the recipe needs a single objective block.
function lv25_nonlinear_biharmonic_points(N)
    m = isqrt(N)
    return [(i, j, Int(i > 2), Int(i > 1), Int(i < m), Int(i < m - 1),
             Int(j > 2), Int(j > 1), Int(j < m), Int(j < m - 1)) for j in 1:m for i in 1:m]
end
