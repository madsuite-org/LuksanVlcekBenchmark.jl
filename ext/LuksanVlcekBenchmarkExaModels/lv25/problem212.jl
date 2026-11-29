@inline function LV.lv25_problem212_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_problem212_round, N0)
    EM.@add_var(c, x, N; start = 0.5)
    EM.@add_obj(c, LV.lv25_problem212_first(x))
    EM.@add_obj(c, LV.lv25_problem212_rest(x, k) for k = 2:N)
    return c
end

@inline LV.lv25_problem212_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_problem212_size(N),)

@inline LV.lv25_problem212_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_problem212_recipe(b; kwargs...), LV.lv25_problem212_args(b, N)...; prod = prod)
