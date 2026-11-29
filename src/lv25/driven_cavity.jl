# Driven cavity problem: V-1064 Problem 68, test25.for NEXT = 68.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_driven_cavity_model end
function lv25_driven_cavity_recipe end
function lv25_driven_cavity_args end
# The size the reference uses for a requested N (TIUS25).
lv25_driven_cavity_size(N) = (N >= 16 || throw(ArgumentError("N must be at least 16")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_driven_cavity_round(N) = (N = max(N, 16); isqrt(N)^2)
# The grid side M = INT(SQRT(N)); the variables are x_{i+(j-1)M}, 1 <= i, j <= M.
lv25_driven_cavity_side(N) = isqrt(N)
const lv25_driven_cavity_par = 500.0
# Residual at grid point (i, j) of the 13-point stencil, p = PAR, h = 1/(2(M+2)).
# The flags are 1 where the neighbour two west, west, east, two east (fww, fw,
# fe, fee) and two south, south, north, two north (fss, fs, fn, fnn) is a
# variable.  Boundary values: row M+1 is -h, row M+2 is +h, all others 0.
@inline function lv25_driven_cavity_obj(x, m, i, j, p, h, fww, fw, fe, fee, fss, fs, fn, fnn)
    k = i + (j - 1) * m
    ss = fss * x[k-2*fss*m]
    sw = fs * fw * x[k-fw-fs*m]
    s = fs * x[k-fs*m]
    se = fs * fe * x[k+fe-fs*m]
    ww = fww * x[k-2*fww]
    w = fw * x[k-fw]
    e = fe * x[k+fe]
    ee = fee * x[k+2*fee]
    nw = fw * (fn * x[k-fw+fn*m] - (1 - fn) * h)
    n = fn * x[k+fn*m] - (1 - fn) * h
    ne = fe * (fn * x[k+fe+fn*m] - (1 - fn) * h)
    nn = fnn * x[k+2*fnn*m] + (1 - fnn) * (1 - 2 * fn) * h
    a1 = n - s
    a2 = e - w
    a3 = sw - se + ww - 4 * w + 4 * e - ee + nw - ne
    a4 = ss + sw - 4 * s + se - nw + 4 * n - ne - nn
    return (20 * x[k] + ss + 2 * sw - 8 * s + 2 * se + ww - 8 * w - 8 * e + ee + 2 * nw - 8 * n + 2 * ne + nn +
            p * (a1 * a3 - a2 * a4) / 4)^2 / 2
end
# Every grid point with its neighbour flags, (i, j, fww, fw, fe, fee, fss, fs,
# fn, fnn), so the recipe needs a single objective block.
function lv25_driven_cavity_points(N)
    m = isqrt(N)
    return [(i, j, Int(i > 2), Int(i > 1), Int(i < m), Int(i < m - 1),
             Int(j > 2), Int(j > 1), Int(j < m), Int(j < m - 1)) for j in 1:m for i in 1:m]
end
