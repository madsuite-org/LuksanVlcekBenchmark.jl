# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.6
# y variable does not exist in the original problem; it is introduced to represent the summation in the objective.

function lv20_generalized_broyden_banded_model end
function lv20_generalized_broyden_banded_recipe end
function lv20_generalized_broyden_banded_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_generalized_broyden_banded_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N - 1 + mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_generalized_broyden_banded_round(N) = (N = max(N, 7); N - 1 + mod(N, 2))
@inline lv20_generalized_broyden_banded_xi(x, i) = x[i] * (1 + x[i])
@inline lv20_generalized_broyden_banded_kconstraint(x, k) = 4 * x[2k] - (x[2k-1] - x[2k+1]) * exp(x[2k-1] - x[2k] - x[2k+1]) - 3
@inline lv20_generalized_broyden_banded_yconstraint(y, x, i) = y[i] - x[i-5] * (1 + x[i-5]) - x[i-4] * (1 + x[i-4]) -
    x[i-3] * (1 + x[i-3]) - x[i-2] * (1 + x[i-2]) -
    x[i-1] * (1 + x[i-1]) - x[i] * (1 + x[i]) - x[i+1] * (1 + x[i+1])
@inline lv20_generalized_broyden_banded_ylast(y, x, n) = y[n] - x[n-5] * (1 + x[n-5]) - x[n-4] * (1 + x[n-4]) -
    x[n-3] * (1 + x[n-3]) - x[n-2] * (1 + x[n-2]) - x[n-1] * (1 + x[n-1]) - x[n] * (1 + x[n])
@inline lv20_generalized_broyden_banded_objective(x, y, i) = abs((2 + 5 * x[i]^2) * x[i] + 1 + y[i])^(7 / 3)
# T-aware overload: avoids Float64 inv(3) in the derivative when T is Float32.
# Needed for fp32 GPU backends (Metal, oneAPI) that reject double-precision ops in kernels.
@inline lv20_generalized_broyden_banded_objective(x, y, i, ::Type{T}) where {T} = abs((2 + 5 * x[i]^2) * x[i] + 1 + y[i])^(T(7) / 3)
