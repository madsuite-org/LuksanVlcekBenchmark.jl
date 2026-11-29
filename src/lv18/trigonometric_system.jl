# Trigonometric system: V-767 Problem 4.3, test18.for NEXT = 3.
# The equations F(x) = 0, one per variable, coupled within blocks of five.

function lv18_trigonometric_system_model end
function lv18_trigonometric_system_recipe end
function lv18_trigonometric_system_args end
lv18_trigonometric_system_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N, 5))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_trigonometric_system_round(N) = (N = max(N, 5); N - mod(N, 5))
@inline lv18_trigonometric_system_start(i, N) = 1.0 / N
lv18_trigonometric_system_start_values(N) = [lv18_trigonometric_system_start(i, N) for i in 1:N]
# Equation k = 5(j-1) + r of block j (r = 1, ..., 5).
@inline lv18_trigonometric_system_equation(x, j, r) =
    5 - j * (1 - cos(x[5j-5+r])) - sin(x[5j-5+r]) -
    cos(x[5j-4]) - cos(x[5j-3]) - cos(x[5j-2]) - cos(x[5j-1]) - cos(x[5j])
