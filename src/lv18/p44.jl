# Problem 44 (only in test18.for, not in V-767): test18.for NEXT = 44.
# The equations F(x) = 0 on an M x M grid, N = M^2, unknown k = i + (j - 1) M.
# test18.for has no lower bound on N here; M = 1 would index outside x, so N >= 4.

function lv18_p44_model end
function lv18_p44_recipe end
function lv18_p44_args end
lv18_p44_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); isqrt(N)^2)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_p44_round(N) = (N = max(N, 4); isqrt(N)^2)
lv18_p44_side(N) = isqrt(N)
@inline lv18_p44_h2(M) = 1 / (M + 1)^2
@inline lv18_p44_center(x, i, j, M, h2) = 4 * x[i+(j-1)*M] + h2 * x[i+(j-1)*M]^2
@inline lv18_p44_west(x, i, j, M) = -x[i+(j-1)*M-1]
@inline lv18_p44_east(x, i, j, M) = -x[i+(j-1)*M+1]
@inline lv18_p44_south(x, i, j, M) = -x[i+(j-1)*M-M]
@inline lv18_p44_north(x, i, j, M) = -x[i+(j-1)*M+M]
# Boundary sources, h = 1 / (M + 1): on the sides i = 1 and j = 1 (`first`,
# t = the other index) and on the sides i = M and j = M (`last`).
@inline lv18_p44_first(t, M) = -12 / (t * (1 / (M + 1)) + 1)^2
@inline lv18_p44_last(t, M) = -12 / (t * (1 / (M + 1)) + 2)^2
