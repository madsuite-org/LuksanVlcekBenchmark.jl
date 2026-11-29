# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.3

function lv20_chained_powell_singular_model end
function lv20_chained_powell_singular_recipe end
function lv20_chained_powell_singular_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_chained_powell_singular_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_chained_powell_singular_round(N) = (N = max(N, 4); N - mod(N, 2))
@inline lv20_chained_powell_singular_start(i) = mod(i, 4) == 1 ? 3.0 : mod(i, 4) == 2 ? -1.0 : mod(i, 4) == 3 ? 0.0 : 1.0
@inline lv20_chained_powell_singular_constraint1(x) = 3 * x[1]^3 + 2 * x[2] - 5 + sin(x[1] - x[2]) * sin(x[1] + x[2])
@inline lv20_chained_powell_singular_constraint2(x, N) = 4 * x[N] - x[N-1] * exp(x[N-1] - x[N]) - 3
@inline lv20_chained_powell_singular_objective(x, i) = (x[2i-1] + 10 * x[2i])^2 + 5 * (x[2i+1] - x[2i+2])^2 +
    (x[2i] - 2 * x[2i+1])^4 + 10 * (x[2i-1] - x[2i+2])^4
