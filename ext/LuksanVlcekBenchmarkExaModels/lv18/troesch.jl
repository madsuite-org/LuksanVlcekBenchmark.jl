@inline function LV.lv18_troesch_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_troesch_round, N0)
    p = T(LV.lv18_troesch_p)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = 1)
    EM.@add_con(c, LV.lv18_troesch_first(x, p, h))
    EM.@add_con(c, LV.lv18_troesch_middle(x, k, p, h) for k = 2:N-1)
    EM.@add_con(c, LV.lv18_troesch_last(x, n, p, h) for n in N:N)
    return c
end

@inline LV.lv18_troesch_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_troesch_size(N),)

@inline LV.lv18_troesch_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_troesch_recipe(b; kwargs...), LV.lv18_troesch_args(b, N)...; prod = prod)
