# Trigonometric system: V-1064 Problem 46, test25.for NEXT = 46.
# f = 1/2 sum of the N squared equations, five per block x[5j-4], ..., x[5j].

function lv25_trigonometric_system_model end
function lv25_trigonometric_system_recipe end
function lv25_trigonometric_system_args end
lv25_trigonometric_system_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N - mod(N, 5))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_trigonometric_system_round(N) = (N = max(N, 5); N - mod(N, 5))
# x[i] = 1/N; the start depends on N, so it is a table built from N.
lv25_trigonometric_system_start(N) = fill(1 / N, N)
@inline function lv25_trigonometric_system_objective(x, j)
    b = 5 * j - 5
    s = cos(x[b+1]) + cos(x[b+2]) + cos(x[b+3]) + cos(x[b+4]) + cos(x[b+5])
    f = 0.5 * (5 - j * (1 - cos(x[b+1])) - sin(x[b+1]) - s)^2
    for r in 2:5
        f = f + 0.5 * (5 - j * (1 - cos(x[b+r])) - sin(x[b+r]) - s)^2
    end
    return f
end
