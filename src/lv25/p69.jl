# Problem 69 (unnamed in V-1064): V-1064 Problem 69, test25.for NEXT = 69.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_p69_model end
function lv25_p69_recipe end
function lv25_p69_args end
# The size the reference uses for a requested N (TIUS25).
lv25_p69_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_p69_round(N) = (N = max(N, 3); N)
@inline lv25_p69_start((i, n)) = 5 * min(i / (n + 1), 1 - i / (n + 1))
# h = 1/(N+1), a1 = k h, a2 = (a1 - 1/2)^2.
@inline lv25_p69_source(x, h, k) =
    h^2 * (x[k]^3 + 2.0e-4 * (2.0e-4 * (k * h - 0.5)^2 - 1) * x[k] - 1.0e9 * exp(-3.0e4 * (k * h - 0.5)^2))
@inline lv25_p69_first(x, h) = (2 * x[1] - x[2] + lv25_p69_source(x, h, 1))^2 / 2
@inline lv25_p69_mid(x, h, k) = (2 * x[k] - x[k+1] - x[k-1] + lv25_p69_source(x, h, k))^2 / 2
@inline lv25_p69_last(x, h, n) = (2 * x[n] - x[n-1] + lv25_p69_source(x, h, n))^2 / 2
