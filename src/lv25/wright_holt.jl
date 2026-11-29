# Wright and Holt zero residual problem: V-1064 Problem 30, test25.for NEXT = 30.
# f = 1/2 sum over k = 1..5N of ((x[i]^a - x[j]^b)^c)^2 with i = mod(k, N/2) + 1,
# j = i + N/2, a = 1 for k <= 5N/2 and 2 after, b = 5 - k ÷ (5N/4), c = mod(k, 5) + 1.

function lv25_wright_holt_model end
function lv25_wright_holt_recipe end
function lv25_wright_holt_args end
lv25_wright_holt_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_wright_holt_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv25_wright_holt_start(i) = sin(i)^2
# The indices and exponents of every residual, as a table built from N.
function lv25_wright_holt_terms(N)
    m = 5N
    return [(i = mod(k, N ÷ 2) + 1, j = mod(k, N ÷ 2) + 1 + N ÷ 2, a = k <= m ÷ 2 ? 1 : 2,
             b = 5 - k ÷ (m ÷ 4), c = mod(k, 5) + 1) for k in 1:m]
end
@inline lv25_wright_holt_objective(x, i, j, a, b, c) = 0.5 * ((x[i]^a - x[j]^b)^c)^2
