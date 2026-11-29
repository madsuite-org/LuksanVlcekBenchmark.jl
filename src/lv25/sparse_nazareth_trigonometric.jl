# Sparse modification of the Nazareth trigonometric function:
# V-1064 Problem 8, test25.for NEXT = 8.

function lv25_sparse_nazareth_trigonometric_model end
function lv25_sparse_nazareth_trigonometric_recipe end
function lv25_sparse_nazareth_trigonometric_args end
# The size the reference uses for a requested N (TIUS25).
lv25_sparse_nazareth_trigonometric_size(N) = (N >= 10 || throw(ArgumentError("N must be at least 10")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_sparse_nazareth_trigonometric_round(N) = (N = max(N, 10); N)
@inline lv25_sparse_nazareth_trigonometric_start(i, N) = 1.0 / N
@inline lv25_sparse_nazareth_trigonometric_start(t::Tuple) = lv25_sparse_nazareth_trigonometric_start(t...)
@inline lv25_sparse_nazareth_trigonometric_term(x, i, j) =
    5 * (1 + mod(i, 5) + mod(j, 5)) * sin(x[i]) + (i + j) / 10 * cos(x[i])
# p_j: the band i = j-lo, …, j+hi (lo = min(2, j-1), hi = min(2, N-j)) and
# the far index i2 = j + K (j ≤ K) or j - K (j > K), K = N/2.
@inline function lv25_sparse_nazareth_trigonometric_sum(x, j, i2, lo, hi)
    p = lv25_sparse_nazareth_trigonometric_term(x, j - lo, j)
    for d in (1-lo):hi
        p = p + lv25_sparse_nazareth_trigonometric_term(x, j + d, j)
    end
    return p + lv25_sparse_nazareth_trigonometric_term(x, i2, j)
end
@inline lv25_sparse_nazareth_trigonometric_objective(x, j, i2, N, lo, hi) =
    (N + j - lv25_sparse_nazareth_trigonometric_sum(x, j, i2, lo, hi))^2 / N
