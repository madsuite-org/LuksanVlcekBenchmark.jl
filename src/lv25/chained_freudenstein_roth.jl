# Chained Freudenstein and Roth function: V-1064 Problem 29, test25.for NEXT = 29.
# f = 1/2 sum of the 2(N-1) squared residuals, two per pair (x[i], x[i+1]).

function lv25_chained_freudenstein_roth_model end
function lv25_chained_freudenstein_roth_recipe end
function lv25_chained_freudenstein_roth_args end
lv25_chained_freudenstein_roth_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_chained_freudenstein_roth_round(N) = (N = max(N, 2); N)
# x[i] = 0.5 for i < N, x[N] = -2; the start depends on N, so it is a table built from N.
lv25_chained_freudenstein_roth_start(N) = [i < N ? 0.5 : -2.0 for i in 1:N]
@inline lv25_chained_freudenstein_roth_objective(x, i) =
    0.5 * (x[i] + x[i+1] * ((5 - x[i+1]) * x[i+1] - 2) - 13)^2 +
    0.5 * (x[i] + x[i+1] * ((1 + x[i+1]) * x[i+1] - 14) - 29)^2
