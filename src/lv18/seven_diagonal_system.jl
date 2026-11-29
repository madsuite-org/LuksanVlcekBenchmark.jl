# Seven-diagonal system: V-767 Problem 4.9, test18.for NEXT = 9.
# The equations F(x) = 0, one per variable. The rows near the ends drop terms
# exactly as test18.for does (rows 2, N-2 and N-1 are not plain truncations).

function lv18_seven_diagonal_system_model end
function lv18_seven_diagonal_system_recipe end
function lv18_seven_diagonal_system_args end
lv18_seven_diagonal_system_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_seven_diagonal_system_round(N) = (N = max(N, 7); N)
@inline lv18_seven_diagonal_system_core(x, k) = 8 * x[k] * (x[k]^2 - x[k-1]) - 2 * (1 - x[k])
@inline lv18_seven_diagonal_system_a(x, k) = 4 * (x[k] - x[k+1]^2)
@inline lv18_seven_diagonal_system_b(x, k) = x[k+1] - x[k+2]^2
@inline lv18_seven_diagonal_system_c(x, k) = x[k-1]^2 - x[k-2]
@inline lv18_seven_diagonal_system_d(x, k) = x[k+2] - x[k+3]^2
@inline lv18_seven_diagonal_system_e(x, k) = x[k-2]^2 - x[k-3]
@inline lv18_seven_diagonal_system_first(x) = lv18_seven_diagonal_system_a(x, 1) + lv18_seven_diagonal_system_b(x, 1) +
    lv18_seven_diagonal_system_d(x, 1)
@inline lv18_seven_diagonal_system_second(x) = lv18_seven_diagonal_system_core(x, 2) + lv18_seven_diagonal_system_a(x, 2) +
    x[1]^2 + lv18_seven_diagonal_system_b(x, 2) + lv18_seven_diagonal_system_d(x, 2)
@inline lv18_seven_diagonal_system_third(x) = lv18_seven_diagonal_system_core(x, 3) + lv18_seven_diagonal_system_a(x, 3) +
    lv18_seven_diagonal_system_c(x, 3) + lv18_seven_diagonal_system_b(x, 3) + x[1]^2 + lv18_seven_diagonal_system_d(x, 3)
@inline lv18_seven_diagonal_system_middle(x, k) = lv18_seven_diagonal_system_core(x, k) + lv18_seven_diagonal_system_a(x, k) +
    lv18_seven_diagonal_system_c(x, k) + lv18_seven_diagonal_system_b(x, k) + lv18_seven_diagonal_system_e(x, k) +
    lv18_seven_diagonal_system_d(x, k)
# Row N-2 keeps x[N] but not -x[N+1]^2.
@inline lv18_seven_diagonal_system_antepenultimate(x, n) = lv18_seven_diagonal_system_core(x, n - 2) +
    lv18_seven_diagonal_system_a(x, n - 2) + lv18_seven_diagonal_system_c(x, n - 2) + lv18_seven_diagonal_system_b(x, n - 2) +
    lv18_seven_diagonal_system_e(x, n - 2) + x[n]
# Row N-1 keeps x[N] but not -x[N+1]^2 (and nothing of the x[k+2] terms).
@inline lv18_seven_diagonal_system_penultimate(x, n) = lv18_seven_diagonal_system_core(x, n - 1) +
    lv18_seven_diagonal_system_a(x, n - 1) + lv18_seven_diagonal_system_c(x, n - 1) + x[n] + lv18_seven_diagonal_system_e(x, n - 1)
@inline lv18_seven_diagonal_system_last(x, n) = lv18_seven_diagonal_system_core(x, n) + lv18_seven_diagonal_system_c(x, n) +
    lv18_seven_diagonal_system_e(x, n)
