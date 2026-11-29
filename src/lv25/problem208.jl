# Problem 208 of the cited collection: V-1064 Problem 74, test25.for NEXT = 74.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_problem208_model end
function lv25_problem208_recipe end
function lv25_problem208_args end
# The size the reference uses for a requested N (TIUS25).
# TIUS25 has no lower bound on N; the band x_{k-3}, …, x_{k+3} is split here
# into three left rows, the interior, and three right rows, which needs N >= 6.
lv25_problem208_size(N) = (N >= 6 || throw(ArgumentError("N must be at least 6")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_problem208_round(N) = (N = max(N, 6); N)
@inline lv25_problem208_s(y) = y + y^2
# Residual at x_k from the band values (0 where the band leaves 1:N).
@inline lv25_problem208_obj(xk, xm3, xm2, xm1, xp1, xp2, xp3) =
    ((1 + xk^2) * xk + 1 - (lv25_problem208_s(xm3) + lv25_problem208_s(xm2) + lv25_problem208_s(xm1) +
        lv25_problem208_s(xp1) + lv25_problem208_s(xp2) + lv25_problem208_s(xp3)))^2 / 2
