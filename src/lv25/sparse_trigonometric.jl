# Sparse trigonometric function: V-1064 Problem 38, test25.for NEXT = 38.
# f = 1/2 sum of squared residuals, four per block (x[k+1], ..., x[k+4]), k = 0, 2, ..., N-4.

function lv25_sparse_trigonometric_model end
function lv25_sparse_trigonometric_recipe end
function lv25_sparse_trigonometric_args end
lv25_sparse_trigonometric_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N - 4, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_sparse_trigonometric_round(N) = (N = max(N, 4); N - mod(N - 4, 2))
@inline function lv25_sparse_trigonometric_start(i)
    r = mod(i, 4)
    return r == 1 ? -0.8 : r == 2 ? 1.2 : r == 3 ? -1.2 : 0.8
end
const lv25_sparse_trigonometric_y = (30.6, 72.2, 124.4, 187.4)
# Residual l of the block at offset k.
@inline function lv25_sparse_trigonometric_residual(x, k, l)
    f = -lv25_sparse_trigonometric_y[l]
    for j in 1:4
        f = f + ((1 - 2 * mod(j, 2)) * l * j * j) * sin(x[k+j]) + (l * l * j) * cos(x[k+j])
    end
    return f
end
@inline lv25_sparse_trigonometric_objective(x, k) =
    0.5 * lv25_sparse_trigonometric_residual(x, k, 1)^2 + 0.5 * lv25_sparse_trigonometric_residual(x, k, 2)^2 +
    0.5 * lv25_sparse_trigonometric_residual(x, k, 3)^2 + 0.5 * lv25_sparse_trigonometric_residual(x, k, 4)^2
