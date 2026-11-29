# Problem 213 of the cited collection: V-1064 Problem 76, test25.for NEXT = 76.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem213_model end
function lv25_problem213_recipe end
function lv25_problem213_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N; N = 1 is a separate residual in TFFU25.
lv25_problem213_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem213_round(N) = (N = max(N, 1); N)
# h = 1/(N+1).
@inline lv25_problem213_single(x, h) = (2 * x[1] - 1 + h^2 * (x[1] + sin(x[1])))^2 / 2
@inline lv25_problem213_first(x, h) = (2 * x[1] - x[2] + h^2 * (x[1] + sin(x[1])))^2 / 2
@inline lv25_problem213_mid(x, h, k) = (-x[k-1] + 2 * x[k] - x[k+1] + h^2 * (x[k] + sin(x[k])))^2 / 2
@inline lv25_problem213_last(x, h, n) = (-x[n-1] + 2 * x[n] - 1 + h^2 * (x[n] + sin(x[n])))^2 / 2
