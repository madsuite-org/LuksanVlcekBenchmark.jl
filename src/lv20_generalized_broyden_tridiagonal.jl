# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.5
# Extra objective terms are introduced to handle x[0] == 0 and x[n+1] == 0

function lv20_generalized_broyden_tridiagonal_model end
function lv20_generalized_broyden_tridiagonal_recipe end
function lv20_generalized_broyden_tridiagonal_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_generalized_broyden_tridiagonal_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_generalized_broyden_tridiagonal_round(N) = (N = max(N, 3); N)
@inline lv20_generalized_broyden_tridiagonal_constraint(x, k) = 8 * x[k+2] * (x[k+2]^2 - x[k+1]) - 2 * (1 - x[k+2]) +
    4 * (x[k+2] - x[k+3]^2) + x[k+1]^2 - x[k] + x[k+3] - x[k+4]^2
@inline lv20_generalized_broyden_tridiagonal_objective(x, i) = abs((3 - 2 * x[i]) * x[i] - x[i-1] - x[i+1] + 1)^(7 / 3)
@inline lv20_generalized_broyden_tridiagonal_objective_boundary(x, N) = abs((3 - 2 * x[1]) * x[1] - x[2] + 1)^(7 / 3) + abs((3 - 2 * x[N]) * x[N] - x[N-1] + 1)^(7 / 3)
# T-aware overloads: avoid Float64 inv(3) in the derivative when T is Float32.
# Needed for fp32 GPU backends (Metal, oneAPI) that reject double-precision ops in kernels.
@inline lv20_generalized_broyden_tridiagonal_objective(x, i, ::Type{T}) where {T} = abs((3 - 2 * x[i]) * x[i] - x[i-1] - x[i+1] + 1)^(T(7) / 3)
@inline lv20_generalized_broyden_tridiagonal_objective_boundary(x, N, ::Type{T}) where {T} = abs((3 - 2 * x[1]) * x[1] - x[2] + 1)^(T(7) / 3) + abs((3 - 2 * x[N]) * x[N] - x[N-1] + 1)^(T(7) / 3)
