# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.9

function lv20_modified_brown_model end
function lv20_modified_brown_recipe end
function lv20_modified_brown_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_modified_brown_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_modified_brown_round(N) = (N = max(N, 6); N - mod(N, 2))
@inline lv20_modified_brown_constraint1(x) = 4 * (x[1] - x[2]^2) + x[2] - x[3]^2 + x[3] - x[4]^2
@inline lv20_modified_brown_constraint2(x) = 8 * x[2] * (x[2]^2 - x[1]) - 2 * (1 - x[2]) + 4 * (x[2] - x[3]^2) + x[1]^2 + x[3] - x[4]^2 + x[4] - x[5]^2
@inline lv20_modified_brown_constraint3(x) = 8 * x[3] * (x[3]^2 - x[2]) - 2 * (1 - x[3]) + 4 * (x[3] - x[4]^2) + x[2]^2 - x[1] + x[4] - x[5]^2 + x[1]^2 + x[5] - x[6]^2
@inline lv20_modified_brown_constraint4(x, n) = 8 * x[n-2] * (x[n-2]^2 - x[n-3]) - 2 * (1 - x[n-2]) + 4 * (x[n-2] - x[n-1]^2) + x[n-3]^2 - x[n-4] + x[n-1] - x[n]^2 + x[n-4]^2 + x[n] - x[n-5]
@inline lv20_modified_brown_constraint5(x, n) = 8 * x[n-1] * (x[n-1]^2 - x[n-2]) - 2 * (1 - x[n-1]) + 4 * (x[n-1] - x[n]^2) + x[n-2]^2 - x[n-3] + x[n] + x[n-3]^2 - x[n-4]
@inline lv20_modified_brown_constraint6(x, n) = 8 * x[n] * (x[n]^2 - x[n-1]) - 2 * (1 - x[n]) + x[n-1]^2 - x[n-2] + x[n-2]^2 - x[n-3]
@inline lv20_modified_brown_objective(x, i) = (x[2i-1] - 3)^2 / 10000 - (x[2i-1] - x[2i]) + exp(20 * (x[2i-1] - x[2i]))
# T-aware overload: avoids Float64 inv(10000) constant in the derivative when T is Float32.
@inline lv20_modified_brown_objective(x, i, ::Type{T}) where {T} = (x[2i-1] - 3)^2 / T(10000) - (x[2i-1] - x[2i]) + exp(20 * (x[2i-1] - x[2i]))
