# Banded trigonometric problem: V-1064 Problem 16, test25.for NEXT = 16.

function lv25_banded_trigonometric_model end
function lv25_banded_trigonometric_recipe end
function lv25_banded_trigonometric_args end
# The size the reference uses for a requested N (TIUS25).
lv25_banded_trigonometric_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_banded_trigonometric_round(N) = (N = max(N, 3); N)
# Term j; `lo`/`hi` say whether x[j-1] / x[j+1] exist.
@inline function lv25_banded_trigonometric_objective(x, j, lo, hi)
    a = j * (1 - cos(x[j]))
    lo && (a = a + j * sin(x[j-1]))
    hi && (a = a - j * sin(x[j+1]))
    return a
end
