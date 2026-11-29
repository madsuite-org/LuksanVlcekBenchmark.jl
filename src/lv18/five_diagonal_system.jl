# Five-diagonal system: V-767 Problem 4.8, test18.for NEXT = 8.
# The equations F(x) = 0, one per variable.

function lv18_five_diagonal_system_model end
function lv18_five_diagonal_system_recipe end
function lv18_five_diagonal_system_args end
lv18_five_diagonal_system_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_five_diagonal_system_round(N) = (N = max(N, 5); N)
@inline lv18_five_diagonal_system_core(x, k) = 8 * x[k] * (x[k]^2 - x[k-1]) - 2 * (1 - x[k])
@inline lv18_five_diagonal_system_a(x, k) = 4 * (x[k] - x[k+1]^2)
@inline lv18_five_diagonal_system_b(x, k) = x[k+1] - x[k+2]^2
@inline lv18_five_diagonal_system_c(x, k) = x[k-1]^2 - x[k-2]
@inline lv18_five_diagonal_system_first(x) = lv18_five_diagonal_system_a(x, 1) + lv18_five_diagonal_system_b(x, 1)
@inline lv18_five_diagonal_system_second(x) = lv18_five_diagonal_system_core(x, 2) + lv18_five_diagonal_system_a(x, 2) +
    lv18_five_diagonal_system_b(x, 2)
@inline lv18_five_diagonal_system_middle(x, k) = lv18_five_diagonal_system_core(x, k) + lv18_five_diagonal_system_a(x, k) +
    lv18_five_diagonal_system_c(x, k) + lv18_five_diagonal_system_b(x, k)
@inline lv18_five_diagonal_system_penultimate(x, n) = lv18_five_diagonal_system_core(x, n - 1) +
    lv18_five_diagonal_system_a(x, n - 1) + lv18_five_diagonal_system_c(x, n - 1)
@inline lv18_five_diagonal_system_last(x, n) = lv18_five_diagonal_system_core(x, n) + lv18_five_diagonal_system_c(x, n)
