@inline function LV.lv18_p41_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_p41_round, N0)
    h2 = (one(T) / (N + 1))^2
    s = EM.ArgNode1(LV.lv18_p41_split, N)
    EM.@add_var(c, x, N; start = one(T))
    con = EM.@add_con(c, LV.lv18_p41_center(x, k, N, h2) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_p41_west(x, k) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_p41_east(x, k) for k in 1:N-1)
    EM.@add_con!(c, con, k => LV.lv18_p41_constant(k, h2 * T(LV.lv18_p41_ca)) for k in 1:s)
    EM.@add_con!(c, con, k => LV.lv18_p41_constant(k, -h2 * T(LV.lv18_p41_cb)) for k in s+1:N)
    EM.@add_con!(c, con, k => LV.lv18_p41_constant(k, -T(LV.lv18_p41_al)) for k in 1:1)
    EM.@add_con!(c, con, n => LV.lv18_p41_constant(n, -T(LV.lv18_p41_be)) for n in N:N)
    return c
end

@inline LV.lv18_p41_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_p41_size(N),)

@inline LV.lv18_p41_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_p41_recipe(b; kwargs...), LV.lv18_p41_args(b, N)...; prod = prod)
