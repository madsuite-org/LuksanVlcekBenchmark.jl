# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.1

function lv20_chained_rosenbrock_model end
function lv20_chained_rosenbrock_recipe end
function lv20_chained_rosenbrock_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_chained_rosenbrock_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_chained_rosenbrock_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv20_chained_rosenbrock_start(i) = mod(i, 2) == 1 ? -1.2 : 1.0
@inline lv20_chained_rosenbrock_constraint(x, i) = 3x[i+1]^3 + 2 * x[i+2] - 5 + sin(x[i+1] - x[i+2])sin(x[i+1] + x[i+2]) + 4x[i+1] - x[i]exp(x[i] - x[i+1]) - 3
@inline lv20_chained_rosenbrock_objective(x, i) = 100 * (x[i]^2 - x[i+1])^2 + (x[i] - 1)^2
