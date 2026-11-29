# Problem 70 (unnamed in V-1064): V-1064 Problem 70, test25.for NEXT = 70.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_p70_model end
function lv25_p70_recipe end
function lv25_p70_args end
# The size the reference uses for a requested N (TIUS25).
lv25_p70_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_p70_round(N) = (N = max(N, 3); N)
@inline lv25_p70_start((i, n)) = 5 * min(i / (n + 1), 1 - i / (n + 1))
# The source term carries a3 = -1e6 where k h < 1/2 and +1e6 elsewhere
# (h = 1/(N+1) rounded as in the Fortran).  The first `lv25_p70_split(N)`
# indices are those with k h < 1/2; k = 1 always is, k = N never.
lv25_p70_split(N) = count(k -> k * (1.0 / (N + 1)) < 0.5, 1:N)
@inline lv25_p70_e(h, k) = 5.0e8 * exp(-1.0e4 * (k * h - 0.5)^2) * sqrt(abs(k * h - 0.5))
@inline lv25_p70_first(x, h) =
    (2 * x[1] - x[2] + h^2 * (x[1]^3 * exp(x[1]) + lv25_p70_e(h, 1) * x[2] - 1.0e6))^2 / 2
# a3 = s * 1e6, s = ±1.
@inline lv25_p70_mid(x, h, s, k) =
    (2 * x[k] - x[k+1] - x[k-1] + h^2 * (x[k]^3 * exp(x[k]) + lv25_p70_e(h, k) * (x[k+1] - x[k-1]) + s * 1.0e6))^2 / 2
@inline lv25_p70_last(x, h, n) =
    (2 * x[n] - x[n-1] + h^2 * (x[n]^3 * exp(x[n]) - lv25_p70_e(h, n) * x[n-1] - 1.0e6))^2 / 2
