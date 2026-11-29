# Problem 31 (only in test18.for, not in V-767): test18.for NEXT = 31.
# A two-point boundary value problem, h = 1 / (N + 1).

function lv18_p31_model end
function lv18_p31_recipe end
function lv18_p31_args end
lv18_p31_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_p31_round(N) = (N = max(N, 3); N)
@inline lv18_p31_start(i, N) = 5 * min(i / (N + 1), 1 - i / (N + 1))
# The starting point as a vector (it depends on N, not only on i).
lv18_p31_x0(N) = [lv18_p31_start(i, N) for i in 1:N]
@inline lv18_p31_center(x, k, h) = 2 * x[k] + h^2 * (x[k]^3 +
    2.0e-4 * (2.0e-4 * (k * h - 0.5)^2 - 1) * x[k] - 1.0e9 * exp(-3.0e4 * (k * h - 0.5)^2))
@inline lv18_p31_west(x, k) = -x[k-1]
@inline lv18_p31_east(x, k) = -x[k+1]
