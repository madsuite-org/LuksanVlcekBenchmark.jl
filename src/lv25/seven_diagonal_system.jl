# Seven-diagonal system: V-1064 Problem 51, test25.for NEXT = 51.
# f = 1/2 sum of the N squared equations.

function lv25_seven_diagonal_system_model end
function lv25_seven_diagonal_system_recipe end
function lv25_seven_diagonal_system_args end
lv25_seven_diagonal_system_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_seven_diagonal_system_round(N) = (N = max(N, 7); N)
# The pieces of equation k: coupling backward (b1, b2, b3) and forward (f1, f2, f3).
@inline lv25_seven_diagonal_system_b1(x, k) = 8 * x[k] * (x[k]^2 - x[k-1]) - 2 * (1 - x[k])
@inline lv25_seven_diagonal_system_f1(x, k) = 4 * (x[k] - x[k+1]^2)
@inline lv25_seven_diagonal_system_b2(x, k) = x[k-1]^2 - x[k-2]
@inline lv25_seven_diagonal_system_f2(x, k) = x[k+1] - x[k+2]^2
@inline lv25_seven_diagonal_system_b3(x, k) = x[k-2]^2 - x[k-3]
@inline lv25_seven_diagonal_system_f3(x, k) = x[k+2] - x[k+3]^2
@inline lv25_seven_diagonal_system_first(x) =
    0.5 * (lv25_seven_diagonal_system_f1(x, 1) + lv25_seven_diagonal_system_f2(x, 1) + lv25_seven_diagonal_system_f3(x, 1))^2
@inline lv25_seven_diagonal_system_second(x) =
    0.5 * (lv25_seven_diagonal_system_b1(x, 2) + lv25_seven_diagonal_system_f1(x, 2) + x[1]^2 +
           lv25_seven_diagonal_system_f2(x, 2) + lv25_seven_diagonal_system_f3(x, 2))^2
@inline lv25_seven_diagonal_system_third(x) =
    0.5 * (lv25_seven_diagonal_system_b1(x, 3) + lv25_seven_diagonal_system_f1(x, 3) + lv25_seven_diagonal_system_b2(x, 3) +
           lv25_seven_diagonal_system_f2(x, 3) + x[1]^2 + lv25_seven_diagonal_system_f3(x, 3))^2
@inline lv25_seven_diagonal_system_middle(x, k) =
    0.5 * (lv25_seven_diagonal_system_b1(x, k) + lv25_seven_diagonal_system_f1(x, k) + lv25_seven_diagonal_system_b2(x, k) +
           lv25_seven_diagonal_system_f2(x, k) + lv25_seven_diagonal_system_b3(x, k) + lv25_seven_diagonal_system_f3(x, k))^2
# Equation N-2 (k = n - 2).
@inline function lv25_seven_diagonal_system_antepenultimate(x, n)
    k = n - 2
    return 0.5 * (lv25_seven_diagonal_system_b1(x, k) + lv25_seven_diagonal_system_f1(x, k) + lv25_seven_diagonal_system_b2(x, k) +
                  lv25_seven_diagonal_system_f2(x, k) + lv25_seven_diagonal_system_b3(x, k) + x[k+2])^2
end
# Equation N-1 (k = n - 1).
@inline function lv25_seven_diagonal_system_penultimate(x, n)
    k = n - 1
    return 0.5 * (lv25_seven_diagonal_system_b1(x, k) + lv25_seven_diagonal_system_f1(x, k) + lv25_seven_diagonal_system_b2(x, k) +
                  x[k+1] + lv25_seven_diagonal_system_b3(x, k))^2
end
@inline lv25_seven_diagonal_system_last(x, n) =
    0.5 * (lv25_seven_diagonal_system_b1(x, n) + lv25_seven_diagonal_system_b2(x, n) + lv25_seven_diagonal_system_b3(x, n))^2
