# Problem 202 of the cited collection: V-1064 Problem 71, test25.for NEXT = 71.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem202_model end
function lv25_problem202_recipe end
function lv25_problem202_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N here; N = 1 leaves the single residual
# x_1 - x_1^2/10.
lv25_problem202_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem202_round(N) = (N = max(N, 1); N)
@inline lv25_problem202_mid(x, k) = (x[k] - 0.1 * x[k+1]^2)^2 / 2
@inline lv25_problem202_last(x, n) = (x[n] - 0.1 * x[1]^2)^2 / 2
