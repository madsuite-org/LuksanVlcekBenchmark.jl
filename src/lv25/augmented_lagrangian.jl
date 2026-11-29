# Augmented Lagrangian function: V-1064 Problem 11, test25.for NEXT = 11.

function lv25_augmented_lagrangian_model end
function lv25_augmented_lagrangian_recipe end
function lv25_augmented_lagrangian_args end
# The size the reference uses for a requested N (TIUS25).
lv25_augmented_lagrangian_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N, 5))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_augmented_lagrangian_round(N) = (N = max(N, 5); N - mod(N, 5))
@inline lv25_augmented_lagrangian_start(i) =
    i == 1 ? -2.0 : i == 2 ? 2.0 : mod(i, 5) == 3 ? 2.0 : -1.0
const lv25_augmented_lagrangian_p = -0.2008e-2
const lv25_augmented_lagrangian_q = -0.1900e-2
const lv25_augmented_lagrangian_r = -0.0261e-2
# Block i = 1, …, N/5 over x[5i-4], …, x[5i].
@inline function lv25_augmented_lagrangian_objective(x, i, p, q, r)
    a = exp(x[5i-4] * x[5i-3] * x[5i-2] * x[5i-1] * x[5i])
    b = x[5i-4]^2 + x[5i-3]^2 + x[5i-2]^2 + x[5i-1]^2 + x[5i]^2 - 10 - p
    c = x[5i-3] * x[5i-2] - 5 * x[5i-1] * x[5i] - q
    d = x[5i-4]^3 + x[5i-3]^3 + 1 - r
    return a + 10 * (b^2 + c^2 + d^2)
end
