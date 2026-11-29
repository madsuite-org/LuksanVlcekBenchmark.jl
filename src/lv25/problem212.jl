# Problem 212 of the cited collection: V-1064 Problem 75, test25.for NEXT = 75.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem212_model end
function lv25_problem212_recipe end
function lv25_problem212_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N.
lv25_problem212_size(N) = (N >= 1 || throw(ArgumentError("N must be at least 1")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem212_round(N) = (N = max(N, 1); N)
@inline lv25_problem212_first(x) = x[1]^2 / 2
@inline lv25_problem212_rest(x, k) = (cos(x[k-1]) + x[k] - 1)^2 / 2
