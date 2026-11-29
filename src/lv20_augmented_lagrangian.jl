# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.8

function lv20_augmented_lagrangian_model end
function lv20_augmented_lagrangian_recipe end
function lv20_augmented_lagrangian_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_augmented_lagrangian_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N, 5))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_augmented_lagrangian_round(N) = (N = max(N, 5); N - mod(N, 5))
@inline lv20_augmented_lagrangian_start(i) = mod(i, 2) == 1 ? -1.0 : 2.0
# The unit scalar `o` carries the numeric type, so start generators capture
# an isbits value (GPU kernels reject Type{T} closure captures).
@inline lv20_augmented_lagrangian_start(i, o) = mod(i, 2) == 1 ? -o : 2o
const lv20_augmented_lagrangian_l1 = -0.002008
const lv20_augmented_lagrangian_l2 = -0.001900
const lv20_augmented_lagrangian_l3 = -0.000261
@inline lv20_augmented_lagrangian_constraint(x, h, k) = 2 * x[k+1] + h^2 * ((x[k+1] + h * (k+1) + 1)^3) / 2 - x[k] - x[k+2]
# T-aware overload: the trailing /2 produces a Float64 inv(2) in the derivative
# even when h is Float32 — wrap the divisor in T(2) so the kernel stays in T.
@inline lv20_augmented_lagrangian_constraint(x, h, k, ::Type{T}) where {T} = 2 * x[k+1] + h^2 * ((x[k+1] + h * (k+1) + 1)^3) / T(2) - x[k] - x[k+2]
@inline lv20_augmented_lagrangian_objective(x, l1, l2, l3, i) = exp(x[5i] * x[5i-1] * x[5i-2] * x[5i-3] * x[5i-4]) +
    10 * ((x[5i]^2 + x[5i-1]^2 + x[5i-2]^2 + x[5i-3]^2 + x[5i-4]^2 - 10 - l1)^2 +
    (x[5i-3] * x[5i-2] - 5 * x[5i-1] * x[5i] - l2)^2 +
    (x[5i-4]^3 + x[5i-3]^3 + 1 - l3)^2)
