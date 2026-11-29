@inline function LV.lv25_troesch_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_troesch_round, N0)
    p = T(LV.lv25_troesch_par)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = 1.0)
    EM.@add_obj(c, LV.lv25_troesch_first(x, h, p))
    EM.@add_obj(c, LV.lv25_troesch_mid(x, h, p, k) for k = 2:N-1)
    EM.@add_obj(c, LV.lv25_troesch_last(x, h, p, n) for n in N:N)
    return c
end

@inline LV.lv25_troesch_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_troesch_size(N),)

@inline LV.lv25_troesch_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_troesch_recipe(b; kwargs...), LV.lv25_troesch_args(b, N)...; prod = prod)
