@inline function LV.lv25_wright_holt_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_wright_holt_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_wright_holt_start, 1:N))
    EM.@add_obj(c, LV.lv25_wright_holt_objective(x, d.i, d.j, d.a, d.b, d.c) for d in EM.ArgNode1(LV.lv25_wright_holt_terms, N))
    return c
end

@inline LV.lv25_wright_holt_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_wright_holt_size(N),)

@inline LV.lv25_wright_holt_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_wright_holt_recipe(b; kwargs...), LV.lv25_wright_holt_args(b, N)...; prod = prod)
