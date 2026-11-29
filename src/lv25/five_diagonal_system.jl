# Five-diagonal system: V-1064 Problem 50, test25.for NEXT = 50.
# f = 1/2 sum of the N squared equations.

function lv25_five_diagonal_system_model end
function lv25_five_diagonal_system_recipe end
function lv25_five_diagonal_system_args end
lv25_five_diagonal_system_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_five_diagonal_system_round(N) = (N = max(N, 5); N)
# The pieces of equation k: coupling to x[k-1], to x[k+1], to x[k-2], to x[k+2].
@inline lv25_five_diagonal_system_b1(x, k) = 8 * x[k] * (x[k]^2 - x[k-1]) - 2 * (1 - x[k])
@inline lv25_five_diagonal_system_f1(x, k) = 4 * (x[k] - x[k+1]^2)
@inline lv25_five_diagonal_system_b2(x, k) = x[k-1]^2 - x[k-2]
@inline lv25_five_diagonal_system_f2(x, k) = x[k+1] - x[k+2]^2
@inline lv25_five_diagonal_system_first(x) =
    0.5 * (lv25_five_diagonal_system_f1(x, 1) + lv25_five_diagonal_system_f2(x, 1))^2
@inline lv25_five_diagonal_system_second(x) =
    0.5 * (lv25_five_diagonal_system_b1(x, 2) + lv25_five_diagonal_system_f1(x, 2) + lv25_five_diagonal_system_f2(x, 2))^2
@inline lv25_five_diagonal_system_middle(x, k) =
    0.5 * (lv25_five_diagonal_system_b1(x, k) + lv25_five_diagonal_system_f1(x, k) +
           lv25_five_diagonal_system_b2(x, k) + lv25_five_diagonal_system_f2(x, k))^2
@inline lv25_five_diagonal_system_penultimate(x, n) =
    0.5 * (lv25_five_diagonal_system_b1(x, n - 1) + lv25_five_diagonal_system_f1(x, n - 1) + lv25_five_diagonal_system_b2(x, n - 1))^2
@inline lv25_five_diagonal_system_last(x, n) =
    0.5 * (lv25_five_diagonal_system_b1(x, n) + lv25_five_diagonal_system_b2(x, n))^2
