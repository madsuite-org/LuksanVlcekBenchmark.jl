# Flow in a channel: V-1064 Problem 60, test25.for NEXT = 60.
# F(x) = 1/2 sum_k f_k(x)^2 (TFFU25).

function lv25_flow_in_channel_model end
function lv25_flow_in_channel_recipe end
function lv25_flow_in_channel_args end
# The size the reference uses for a requested N (TIUS25).
lv25_flow_in_channel_size(N) = (N >= 5 || throw(ArgumentError("N must be at least 5")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_flow_in_channel_round(N) = (N = max(N, 5); N)
# The start depends on N: it is generated over (i, N) pairs.
@inline lv25_flow_in_channel_start((i, n)) = ((i + 0.5) / (n + 2) - 0.5)^2
# Residual at x_k from its neighbours x_{k-2}, …, x_{k+2}; the boundary values
# are x_{-1} = x_0 = 0 and x_{N+1} = x_{N+2} = 1.  p = PAR = 500/(N+2).
@inline lv25_flow_in_channel_res(xk, xm2, xm1, xp1, xp2, p) =
    6 * xk - 4 * xm1 + xm2 + xp2 - 4 * xp1 -
    p * ((xp1 - xm1) * (xm1 + xp1) - xk * (2 * xm1 - xm2 + xp2 - 2 * xp1)) / 2
@inline lv25_flow_in_channel_first(x, p) = lv25_flow_in_channel_res(x[1], 0, 0, x[2], x[3], p)^2 / 2
@inline lv25_flow_in_channel_second(x, p) = lv25_flow_in_channel_res(x[2], 0, x[1], x[3], x[4], p)^2 / 2
@inline lv25_flow_in_channel_mid(x, p, k) = lv25_flow_in_channel_res(x[k], x[k-2], x[k-1], x[k+1], x[k+2], p)^2 / 2
@inline lv25_flow_in_channel_penultimate(x, p, n) = lv25_flow_in_channel_res(x[n-1], x[n-3], x[n-2], x[n], 1, p)^2 / 2
@inline lv25_flow_in_channel_last(x, p, n) = lv25_flow_in_channel_res(x[n], x[n-2], x[n-1], 1, 1, p)^2 / 2
