@inline function LV.lv25_generalized_brown1_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_generalized_brown1_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_generalized_brown1_start, 1:N))
    EM.@add_obj(c, LV.lv25_generalized_brown1_objective(x, j) for j = 2:N)
    return c
end

@inline LV.lv25_generalized_brown1_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_generalized_brown1_size(N),)

@inline LV.lv25_generalized_brown1_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_generalized_brown1_recipe(b; kwargs...), LV.lv25_generalized_brown1_args(b, N)...; prod = prod)
