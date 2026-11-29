# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.2

function lv20_chained_wood_model end
function lv20_chained_wood_recipe end
function lv20_chained_wood_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_chained_wood_size(N) = (N >= 8 || throw(ArgumentError("N must be at least 8")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_chained_wood_round(N) = (N = max(N, 8); N - mod(N, 2))
@inline lv20_chained_wood_start(i) = iseven(i) ? 1.0 : -2.0
# The unit scalar `o` carries the numeric type, so start generators capture
# an isbits value (GPU kernels reject Type{T} closure captures).
@inline lv20_chained_wood_start(i, o) = iseven(i) ? o : -2o
@inline lv20_chained_wood_constraint(x, k) = (2 + 5 * x[k+5]^2) * x[k+5] + 1
@inline lv20_chained_wood_constraint_aug(x, k) = x[k] * (1 + x[k]) + x[k+1] * (1 + x[k+1]) + x[k+2] * (1 + x[k+2]) +
    x[k+3] * (1 + x[k+3]) + x[k+4] * (1 + x[k+4]) + x[k+5] * (1 + x[k+5]) + x[k+6] * (1 + x[k+6])
@inline lv20_chained_wood_objective(x, i) = 100 * (x[2i-1]^2 - x[2i])^2 + (x[2i-1] - 1)^2 +
    90  * (x[2i+1]^2 - x[2i+2])^2 + (x[2i+1] - 1)^2 +
    10  * (x[2i] + x[2i+2] - 2)^2 + (x[2i] - x[2i+2])^2 / 10
# T-aware overload: avoids Float64 inv(10) constant in the derivative when T is Float32.
# Needed for fp32 GPU backends (Metal, oneAPI) that reject double-precision ops in kernels.
@inline lv20_chained_wood_objective(x, i, ::Type{T}) where {T} = 100 * (x[2i-1]^2 - x[2i])^2 + (x[2i-1] - 1)^2 +
    90  * (x[2i+1]^2 - x[2i+2])^2 + (x[2i+1] - 1)^2 +
    10  * (x[2i] + x[2i+2] - 2)^2 + (x[2i] - x[2i+2])^2 / T(10)
