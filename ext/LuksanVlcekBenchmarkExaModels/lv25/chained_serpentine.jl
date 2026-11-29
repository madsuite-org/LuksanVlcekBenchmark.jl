@inline function LV.lv25_chained_serpentine_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    EM.@add_var(c, x, N; start = -0.8)
    EM.@add_obj(c, LV.lv25_chained_serpentine_objective(x, i) for i = 1:N-1)
    return c
end

@inline LV.lv25_chained_serpentine_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_chained_serpentine_size(N),)

@inline LV.lv25_chained_serpentine_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_chained_serpentine_recipe(b; kwargs...), LV.lv25_chained_serpentine_args(b, N)...; prod = prod)
