@inline function LV.lv25_augmented_lagrangian_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_augmented_lagrangian_round, N0)
    p = T(LV.lv25_augmented_lagrangian_p)
    q = T(LV.lv25_augmented_lagrangian_q)
    r = T(LV.lv25_augmented_lagrangian_r)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_augmented_lagrangian_start, 1:N))
    EM.@add_obj(c, LV.lv25_augmented_lagrangian_objective(x, i, p, q, r) for i = 1:N÷5)
    return c
end

@inline LV.lv25_augmented_lagrangian_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_augmented_lagrangian_size(N),)

@inline LV.lv25_augmented_lagrangian_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_augmented_lagrangian_recipe(b; kwargs...), LV.lv25_augmented_lagrangian_args(b, N)...; prod = prod)
