# Problem 32 (only in test18.for, not in V-767): test18.for NEXT = 32.
# A two-point boundary value problem, h = 1 / (N + 1), t = k h.

function lv18_p32_model end
function lv18_p32_recipe end
function lv18_p32_args end
lv18_p32_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_p32_round(N) = (N = max(N, 3); N)
@inline lv18_p32_start(i, N) = 5 * min(i / (N + 1), 1 - i / (N + 1))
lv18_p32_x0(N) = [lv18_p32_start(i, N) for i in 1:N]
# The jump A3 = -1e6 for t < 1/2, +1e6 for t >= 1/2.  The Fortran tests the
# rounded t = k * (1/(N+1)), which for some odd N falls below 1/2 at k = (N+1)/2;
# this counts the k with A3 = -1e6 the same way (they are k = 1, ..., split).
lv18_p32_split(N) = (h = 1.0 / (N + 1); count(k -> k * h < 0.5, 1:N))
@inline lv18_p32_g(k, h) = 5.0e8 * exp(-1.0e4 * (k * h - 0.5)^2) * sqrt(abs(k * h - 0.5))
@inline lv18_p32_center(x, k, h) = 2 * x[k] + h^2 * x[k]^3 * exp(x[k])
@inline lv18_p32_west(x, k, h) = -x[k-1] - h^2 * lv18_p32_g(k, h) * x[k-1]
@inline lv18_p32_east(x, k, h) = -x[k+1] + h^2 * lv18_p32_g(k, h) * x[k+1]
# h^2 A3 in equations k < N, and -h^2 A3 = -h^2 1e6 in equation N.
@inline lv18_p32_jump(k, h, a) = 0 * k + h^2 * a
