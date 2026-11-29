# Problem 207 of the cited collection: V-1064 Problem 73, test25.for NEXT = 73.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem207_model end
function lv25_problem207_recipe end
function lv25_problem207_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N; N = 1 is a separate residual in TFFU25.
lv25_problem207_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem207_round(N) = (N = max(N, 1); N)
@inline lv25_problem207_single(x) = ((3 - 0.1 * x[1]) * x[1] + 1)^2 / 2
@inline lv25_problem207_first(x) = ((3 - 0.1 * x[1]) * x[1] + 1 - 2 * x[2])^2 / 2
@inline lv25_problem207_mid(x, k) = ((3 - 0.1 * x[k]) * x[k] + 1 - x[k-1] - 2 * x[k+1])^2 / 2
@inline lv25_problem207_last(x, n) = ((3 - 0.1 * x[n]) * x[n] + 1 - x[n-1])^2 / 2
