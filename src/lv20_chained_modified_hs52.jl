# The following question was adopted from Lukšan, L., & Vlček, J. (1999). Sparse and Partially Separable Test Problems for Unconstrained and Equality Constrained Optimization.
# Institute of Computer Science, Academy of Sciences of the Czech Republic. Technical report No. 767 Problem 5.17
# The index in nC would be out of range; the last term in each constraint is therefore not implemented.

function lv20_chained_modified_hs52_model end
function lv20_chained_modified_hs52_recipe end
function lv20_chained_modified_hs52_args end
# The size the reference uses for a requested N (TIUS20 in test20.for).
lv20_chained_modified_hs52_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N - 1, 4))

# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv20_chained_modified_hs52_round(N) = (N = max(N, 5); N - mod(N - 1, 4))
# Constraint index sets — see the note in lv20_chained_hs46.jl.
@inline lv20_chained_modified_hs52_nC(N) = 3 * (N - 1) ÷ 4
lv20_chained_modified_hs52_l1(N) = [4 * div(i-1, 3) for i in 1:3:lv20_chained_modified_hs52_nC(N)]
lv20_chained_modified_hs52_l2(N) = [4 * div(i-1, 3) for i in 2:3:lv20_chained_modified_hs52_nC(N)]
lv20_chained_modified_hs52_l3(N) = [4 * div(i-1, 3) for i in 3:3:lv20_chained_modified_hs52_nC(N)]
@inline lv20_chained_modified_hs52_start(i) = 2.0
@inline lv20_chained_modified_hs52_constraint1(x, l) = x[l+1]^2 + 3 * x[l+2]
@inline lv20_chained_modified_hs52_constraint2(x, l) = x[l+3]^2 + x[l+4] - 2 * x[l+5]
@inline lv20_chained_modified_hs52_constraint3(x, l) = x[l+2]^2 - x[l+5]
@inline lv20_chained_modified_hs52_objective(x, i) = (4 * x[4(i-1)+1] - x[4(i-1)+2])^2 + (x[4(i-1)+2] + x[4(i-1)+3] - 2)^4 +
    (x[4(i-1)+4] - 1)^2 + (x[4(i-1)+5] - 1)^2
