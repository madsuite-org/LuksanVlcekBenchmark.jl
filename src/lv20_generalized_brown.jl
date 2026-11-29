# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.10

function lv20_generalized_brown_model end
function lv20_generalized_brown_recipe end
function lv20_generalized_brown_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_generalized_brown_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_generalized_brown_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv20_generalized_brown_start(i) = isodd(i) ? -1.0 : 1.0
# The unit scalar `o` carries the numeric type, so start generators capture
# an isbits value (GPU kernels reject Type{T} closure captures).
@inline lv20_generalized_brown_start(i, o) = isodd(i) ? -o : o
@inline lv20_generalized_brown_constraint(x, k) = (3 - 2 * x[k+1]) * x[k+1] + 1 - x[k] - 2 * x[k+2]
@inline lv20_generalized_brown_objective(x, i) = (x[2i-1]^2)^(x[2i]^2 + 1) + (x[2i]^2)^(x[2i-1]^2 + 1)
