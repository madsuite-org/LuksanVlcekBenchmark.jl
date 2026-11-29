# Generalized Broyden banded function: V-767 Problem 4.15, test18.for NEXT = 15.
# The equations F(x) = 0, one per variable; equation k sums x[i] * (1 + x[i])
# over i = max(1, k-5), ..., min(N, k+1).

function lv18_generalized_broyden_banded_model end
function lv18_generalized_broyden_banded_recipe end
function lv18_generalized_broyden_banded_args end
lv18_generalized_broyden_banded_size(N) = (N >= 7 || throw(ArgumentError("N must be at least 7")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_generalized_broyden_banded_round(N) = (N = max(N, 7); N)
# Equation k with the band k+lo, ..., k+hi (lo, hi plain integers).
@inline function lv18_generalized_broyden_banded_equation(x, k, lo, hi)
    f = (2 + 5 * x[k]^2) * x[k] + 1
    for j in lo:hi
        f += x[k+j] * (1 + x[k+j])
    end
    return f
end
@inline lv18_generalized_broyden_banded_head(x, k) = lv18_generalized_broyden_banded_equation(x, k, 1 - k, 1)
@inline lv18_generalized_broyden_banded_middle(x, k) = lv18_generalized_broyden_banded_equation(x, k, -5, 1)
@inline lv18_generalized_broyden_banded_last(x, n) = lv18_generalized_broyden_banded_equation(x, n, -5, 0)
