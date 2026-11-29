# Extended Wood problem: V-1064 Problem 56, test25.for NEXT = 56.
# F(x) = 1/2 sum f_k(x)^2, four residuals per block of four variables.

function lv25_extended_wood_model end
function lv25_extended_wood_recipe end
function lv25_extended_wood_args end
# The size the reference uses for a requested N (TIUS25).
lv25_extended_wood_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_wood_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv25_extended_wood_start(i) = isodd(i) ? -3.0 : -1.0
# Residual k, by k mod 4 (k = 4i-3, 4i-2, 4i-1, 4i).
@inline lv25_extended_wood_obj1(x, k) = (-200 * x[k] * (x[k+1] - x[k]^2) - (1 - x[k]))^2 / 2
@inline lv25_extended_wood_obj2(x, k) = (200 * (x[k] - x[k-1]^2) + 20.2 * (x[k] - 1) + 19.8 * (x[k+2] - 1))^2 / 2
@inline lv25_extended_wood_obj3(x, k) = (-180 * x[k] * (x[k+1] - x[k]^2) - (1 - x[k]))^2 / 2
@inline lv25_extended_wood_obj4(x, k) = (180 * (x[k] - x[k-1]^2) + 20.2 * (x[k] - 1) + 19.8 * (x[k-2] - 1))^2 / 2
