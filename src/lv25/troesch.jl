# Troesch problem: V-1064 Problem 59, test25.for NEXT = 59.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_troesch_model end
function lv25_troesch_recipe end
function lv25_troesch_args end
# The size the reference uses for a requested N (TIUS25).
lv25_troesch_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_troesch_round(N) = (N = max(N, 3); N)
const lv25_troesch_par = 10.0
# h = 1/(N+1); p = PAR.
@inline lv25_troesch_first(x, h, p) = (2 * x[1] + p * h^2 * sinh(p * x[1]) - x[2])^2 / 2
@inline lv25_troesch_mid(x, h, p, k) = (2 * x[k] + p * h^2 * sinh(p * x[k]) - x[k-1] - x[k+1])^2 / 2
@inline lv25_troesch_last(x, h, p, n) = (2 * x[n] + p * h^2 * sinh(p * x[n]) - x[n-1] - 1)^2 / 2
