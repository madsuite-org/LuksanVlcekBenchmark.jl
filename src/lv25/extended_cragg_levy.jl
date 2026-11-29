# Extended Cragg and Levy problem: V-1064 Problem 53, test25.for NEXT = 53.
# f = 1/2 sum of the N squared residuals, four per block (x[k], ..., x[k+3]), k = 1, 5, 9, ...

function lv25_extended_cragg_levy_model end
function lv25_extended_cragg_levy_recipe end
function lv25_extended_cragg_levy_args end
lv25_extended_cragg_levy_size(N) = (N >= 4 || throw(ArgumentError("N must be at least 4")); N - mod(N, 4))
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_extended_cragg_levy_round(N) = (N = max(N, 4); N - mod(N, 4))
@inline lv25_extended_cragg_levy_start(i) = mod(i, 4) == 1 ? 1.0 : 2.0
# tan is written sin/cos, as in the reference.
@inline lv25_extended_cragg_levy_objective(x, k) =
    0.5 * ((exp(x[k]) - x[k+1])^2)^2 +
    0.5 * (10 * (x[k+1] - x[k+2])^3)^2 +
    0.5 * ((sin(x[k+2] - x[k+3]) / cos(x[k+2] - x[k+3]))^2)^2 +
    0.5 * (x[k+3] - 1)^2
