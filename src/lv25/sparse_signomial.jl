# Sparse signomial function: V-1064 Problem 36, test25.for NEXT = 36.
# f = 1/2 sum of squared residuals, four per block (x[k+1], ..., x[k+4]), k = 0, 2, ..., N-4.

function lv25_sparse_signomial_model end
function lv25_sparse_signomial_recipe end
function lv25_sparse_signomial_args end
lv25_sparse_signomial_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N - 4, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_sparse_signomial_round(N) = (N = max(N, 4); N - mod(N - 4, 2))
@inline function lv25_sparse_signomial_start(i)
    r = mod(i, 4)
    return r == 1 ? -0.8 : r == 2 ? 1.2 : r == 3 ? -1.2 : 0.8
end
const lv25_sparse_signomial_y = (14.4, 6.8, 4.2, 3.2)
# Residual l of the block at offset k.
@inline function lv25_sparse_signomial_residual(x, k, l)
    # sign(t) * |t|^p is written t * |t|^(p - 1).
    f = -lv25_sparse_signomial_y[l]
    for q in 1:3
        a = q * q / l
        for j in 1:4
            t = x[k+j]
            a = a * (t * abs(t)^(j / (q * l) - 1))
        end
        f = f + a
    end
    return f
end
@inline lv25_sparse_signomial_objective(x, k) =
    0.5 * lv25_sparse_signomial_residual(x, k, 1)^2 + 0.5 * lv25_sparse_signomial_residual(x, k, 2)^2 +
    0.5 * lv25_sparse_signomial_residual(x, k, 3)^2 + 0.5 * lv25_sparse_signomial_residual(x, k, 4)^2
