# Discretization of a variational problem: V-1064 Problem 15, test25.for NEXT = 15.

function lv25_discretized_variational_model end
function lv25_discretized_variational_recipe end
function lv25_discretized_variational_args end
# The size the reference uses for a requested N (TIUS25).
lv25_discretized_variational_size(N) = (N >= 3 || throw(ArgumentError("N must be at least 3")); N)
# The same size for the recipe argument, without the check: below the minimum it
# rounds the minimum, so a compiled model never indexes outside its variables.
lv25_discretized_variational_round(N) = (N = max(N, 3); N)
@inline lv25_discretized_variational_start(i, N) = Float64(i) * Float64(N + 1 - i) * (1.0 / (N + 1))^2
@inline lv25_discretized_variational_start(t::Tuple) = lv25_discretized_variational_start(t...)
# Term j = 2, …, N with h = 1/(N+1), q = 2/h, r = 2h.  The Fortran branches on
# |a| ≤ 1e-6, a = x[j-1] - x[j] (a series for (e^x[j-1] - e^x[j])/a); the
# indicator s (1 when |a| > 1e-6, 0 otherwise) blends the two branches, with
# the divisor shifted to 1 + a in the unused branch so it stays finite.
@inline function lv25_discretized_variational_objective(x, j, q, r)
    a = x[j-1] - x[j]
    s = sign(max(abs(a) - 1e-6, 0))
    return q * x[j-1] * a + (1 - s) * (r * exp(x[j]) * (1 + a / 2 * (1 + a / 3 * (1 + a / 4)))) +
        s * (r * (exp(x[j-1]) - exp(x[j])) / (a + (1 - s)))
end
@inline lv25_discretized_variational_objective_last(x, n, q, r) =
    q * x[n]^2 + r * (exp(x[1]) - 1) / x[1] + r * (exp(x[n]) - 1) / x[n]
