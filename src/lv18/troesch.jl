# Troesch problem: V-767 Problem 4.21, test18.for NEXT = 21.
# The equations F(x) = 0, one per variable, with parameter p = 10 and mesh
# width h = 1/(N+1).

function lv18_troesch_model end
function lv18_troesch_recipe end
function lv18_troesch_args end
lv18_troesch_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_troesch_round(N) = (N = max(N, 3); N)
const lv18_troesch_p = 10.0
@inline lv18_troesch_core(x, k, p, h) = 2 * x[k] + p * h^2 * sinh(p * x[k])
@inline lv18_troesch_first(x, p, h) = lv18_troesch_core(x, 1, p, h) - x[2]
@inline lv18_troesch_middle(x, k, p, h) = lv18_troesch_core(x, k, p, h) - x[k-1] - x[k+1]
@inline lv18_troesch_last(x, n, p, h) = lv18_troesch_core(x, n, p, h) - x[n-1] - 1
