# Another trigonometric function: V-1064 Problem 9, test25.for NEXT = 9.

function lv25_another_trigonometric_model end
function lv25_another_trigonometric_recipe end
function lv25_another_trigonometric_args end
# The size the reference uses for a requested N (TIUS25).
lv25_another_trigonometric_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_another_trigonometric_round(N) = (N = max(N, 4); N)
@inline lv25_another_trigonometric_start(i, N) = 1.0 / N
@inline lv25_another_trigonometric_start(t::Tuple) = lv25_another_trigonometric_start(t...)
# p_j is the same sum as in Problem 8 (sparse_nazareth_trigonometric.jl).
@inline lv25_another_trigonometric_objective(x, j, i2, N, lo, hi) =
    (lv25_sparse_nazareth_trigonometric_sum(x, j, i2, lo, hi) + j * (1 - cos(x[j]))) / N
