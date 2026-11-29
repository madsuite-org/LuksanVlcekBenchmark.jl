# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.7

function lv20_trigonometric_tridiagonal_model end
function lv20_trigonometric_tridiagonal_recipe end
function lv20_trigonometric_tridiagonal_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_trigonometric_tridiagonal_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_trigonometric_tridiagonal_round(N) = (N = max(N, 4); N)
@inline lv20_trigonometric_tridiagonal_constraint1(x) = 4 * (x[1] - x[2]^2) + x[2] - x[3]^2
@inline lv20_trigonometric_tridiagonal_constraint2(x) = 8 * x[2] * (x[2]^2 - x[1]) - 2 * (1 - x[2]) + 4 * (x[2] - x[3]^2) + x[3] - x[4]^2
@inline lv20_trigonometric_tridiagonal_constraint3(x, n) = 8 * x[n-1] * (x[n-1]^2 - x[n-2]) - 2 * (1 - x[n-1]) + 4 * (x[n-1] - x[n]^2) + x[n-2]^2 - x[n-3]
@inline lv20_trigonometric_tridiagonal_constraint4(x, n) = 8 * x[n] * (x[n]^2 - x[n-1]) - 2 * (1 - x[n]) + x[n-1]^2 - x[n-2]
@inline lv20_trigonometric_tridiagonal_objective(x, i) = i * (1 - cos(x[i]) + sin(x[i-1]) - sin(x[i+1]))
@inline lv20_trigonometric_tridiagonal_objective_first(x) = 1 - cos(x[1]) - sin(x[2])
@inline lv20_trigonometric_tridiagonal_objective_last(x, n) = n * (1 - cos(x[n]) + sin(x[n-1]))
