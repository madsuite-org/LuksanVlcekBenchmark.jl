# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.13
# The index in nC would be out of range; the last constraint is therefore not implemented.

function lv20_chained_modified_hs48_model end
function lv20_chained_modified_hs48_recipe end
function lv20_chained_modified_hs48_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_chained_modified_hs48_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N - 2, 3))

# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_chained_modified_hs48_round(N) = (N = max(N, 5); N - mod(N - 2, 3))
# Constraint index sets.  These were comprehensions inside the constructor; a
# recipe cannot write one, because the size they run over is not known when the
# structure is built.  As named functions they can be deferred and run once, on
# the instantiated size.  `nC` and the strides are exactly as they were.
@inline lv20_chained_modified_hs48_nC(N) = 2 * (N - 2) ÷ 3
lv20_chained_modified_hs48_l1(N) = [3 * div(i-1, 2) for i in 1:2:lv20_chained_modified_hs48_nC(N)-1]
lv20_chained_modified_hs48_l2(N) = [3 * div(i-1, 2) for i in 2:2:lv20_chained_modified_hs48_nC(N)]
@inline lv20_chained_modified_hs48_start(i) = mod(i, 3) == 1 ? 3.0 : mod(i, 3) == 2 ? 5.0 : -3.0
@inline lv20_chained_modified_hs48_constraint1(x, l) = x[l+1] + x[l+2]^2 + x[l+3] + x[l+4] + x[l+5] - 5
@inline lv20_chained_modified_hs48_constraint2(x, l) = x[l+3]^2 - 2 * (x[l+4] + x[l+5]) + 3
@inline lv20_chained_modified_hs48_objective(x, i) = (x[3(i-1)+1] - 1)^2 + (x[3(i-1)+2] - x[3(i-1)+3])^2 +
    (x[3(i-1)+4] - x[3(i-1)+5])^4
