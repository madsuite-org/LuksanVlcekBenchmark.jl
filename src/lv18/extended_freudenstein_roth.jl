# Extended Freudenstein and Roth function: V-767 Problem 4.11, test18.for NEXT = 11.
# The equations F(x) = 0, one per variable, in pairs.

function lv18_extended_freudenstein_roth_model end
function lv18_extended_freudenstein_roth_recipe end
function lv18_extended_freudenstein_roth_args end
lv18_extended_freudenstein_roth_size(N) = (N >= 2 || throw(ArgumentError("N must be at least 2")); N - mod(N, 2))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_extended_freudenstein_roth_round(N) = (N = max(N, 2); N - mod(N, 2))
@inline lv18_extended_freudenstein_roth_start(i) = mod(i, 2) == 1 ? 90.0 : 60.0
@inline lv18_extended_freudenstein_roth_odd(x, k) = x[k] + ((5 - x[k+1]) * x[k+1] - 2) * x[k+1] - 13
@inline lv18_extended_freudenstein_roth_even(x, k) = x[k-1] + ((x[k] + 1) * x[k] - 14) * x[k] - 29
