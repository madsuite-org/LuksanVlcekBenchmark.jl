# Problem 214 of the cited collection: V-1064 Problem 77, test25.for NEXT = 77.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem214_model end
function lv25_problem214_recipe end
function lv25_problem214_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N; the band x_{k-5}, …, x_{k+1} is split here
# into five left rows, the interior, and the last row, which needs N >= 6.
lv25_problem214_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem214_round(N) = (N = max(N, 6); N)
@inline lv25_problem214_s(y) = y * (1 + y)
# Residual at x_k from the band values (0 where the band leaves 1:N).
@inline lv25_problem214_obj(xk, xm5, xm4, xm3, xm2, xm1, xp1) =
    (xk * (2 + 5 * xk^2) + 1 - (lv25_problem214_s(xm5) + lv25_problem214_s(xm4) + lv25_problem214_s(xm3) +
        lv25_problem214_s(xm2) + lv25_problem214_s(xm1) + lv25_problem214_s(xp1)))^2 / 2
