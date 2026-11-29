# Extended Freudenstein and Roth function: V-1064 Problem 52, test25.for NEXT = 52.
# f = 1/2 sum of the N squared residuals, two per pair (x[k], x[k+1]), k odd.

function lv25_extended_freudenstein_roth_model end
function lv25_extended_freudenstein_roth_recipe end
function lv25_extended_freudenstein_roth_args end
lv25_extended_freudenstein_roth_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_freudenstein_roth_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv25_extended_freudenstein_roth_start(i) = isodd(i) ? 90.0 : 60.0
@inline lv25_extended_freudenstein_roth_objective(x, k) =
    0.5 * (x[k] + ((5 - x[k+1]) * x[k+1] - 2) * x[k+1] - 13)^2 +
    0.5 * (x[k] + ((x[k+1] + 1) * x[k+1] - 14) * x[k+1] - 29)^2
