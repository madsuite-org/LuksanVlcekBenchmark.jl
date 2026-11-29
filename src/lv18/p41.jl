# Problem 41 (only in test18.for, not in V-767): test18.for NEXT = 41.
# A boundary value problem on [-1/2, 1/2] with boundary values al = 0, be = 25:
# h = 1 / (N + 1), t = -1/2 + k h, s = k / (N + 1), u = al (1 - s) + be s + x[k].

function lv18_p41_model end
function lv18_p41_recipe end
function lv18_p41_args end
lv18_p41_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_p41_round(N) = (N = max(N, 3); N)
const lv18_p41_al = 0.0
const lv18_p41_be = 25.0
const lv18_p41_ga = 20.0
const lv18_p41_ca = 0.3
const lv18_p41_cb = 0.3
# The equations k = 1, ..., split have t <= 0 (+ca in ff), the others -cb;
# counted with the rounded t of the Fortran.
lv18_p41_split(N) = (h = 1.0 / (N + 1); count(k -> -0.5 + k * h <= 0, 1:N))
@inline lv18_p41_center(x, k, N, h2) = 2 * x[k] + h2 * (
    lv18_p41_cb * exp(lv18_p41_ga * (lv18_p41_al * (1 - k / (N + 1)) + lv18_p41_be * (k / (N + 1)) + x[k] - lv18_p41_be)) -
    lv18_p41_ca * exp(lv18_p41_ga * (lv18_p41_al - (lv18_p41_al * (1 - k / (N + 1)) + lv18_p41_be * (k / (N + 1)) + x[k]))))
@inline lv18_p41_west(x, k) = -x[k-1]
@inline lv18_p41_east(x, k) = -x[k+1]
# Constant parts: the jump h2 * (+ca or -cb), and the boundary values.
@inline lv18_p41_constant(k, a) = 0 * k + a
