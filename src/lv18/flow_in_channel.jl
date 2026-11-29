# Flow in a channel: V-767 Problem 4.22, test18.for NEXT = 22.
# The equations F(x) = 0, one per variable, with p = 500/(N+2). Equation k
# reads x[k-2], ..., x[k+2] with the boundary values x[-1] = x[0] = 0 and
# x[N+1] = x[N+2] = 1.

function lv18_flow_in_channel_model end
function lv18_flow_in_channel_recipe end
function lv18_flow_in_channel_args end
lv18_flow_in_channel_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv18_flow_in_channel_round(N) = (N = max(N, 5); N)
@inline lv18_flow_in_channel_start(i, N) = ((i + 0.5) / (N + 2) - 0.5)^2
lv18_flow_in_channel_start_values(N) = [lv18_flow_in_channel_start(i, N) for i in 1:N]
# The equation in terms of the five values y[k-2], ..., y[k+2].
@inline lv18_flow_in_channel_stencil(ym2, ym1, y, yp1, yp2, p) =
    6 * y - 4 * ym1 + ym2 + yp2 - 4 * yp1 -
    p * ((yp1 - ym1) * (ym1 + yp1) - y * (2 * ym1 - ym2 + yp2 - 2 * yp1)) / 2
@inline lv18_flow_in_channel_first(x, p) = lv18_flow_in_channel_stencil(0, 0, x[1], x[2], x[3], p)
@inline lv18_flow_in_channel_second(x, p) = lv18_flow_in_channel_stencil(0, x[1], x[2], x[3], x[4], p)
@inline lv18_flow_in_channel_middle(x, k, p) = lv18_flow_in_channel_stencil(x[k-2], x[k-1], x[k], x[k+1], x[k+2], p)
@inline lv18_flow_in_channel_penultimate(x, n, p) = lv18_flow_in_channel_stencil(x[n-3], x[n-2], x[n-1], x[n], 1, p)
@inline lv18_flow_in_channel_last(x, n, p) = lv18_flow_in_channel_stencil(x[n-2], x[n-1], x[n], 1, 1, p)
