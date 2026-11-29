@inline function LV.lv20_augmented_lagrangian_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_augmented_lagrangian_round, N0)
    l1 = T(LV.lv20_augmented_lagrangian_l1)
    l2 = T(LV.lv20_augmented_lagrangian_l2)
    l3 = T(LV.lv20_augmented_lagrangian_l3)
    # Bind the unit scalar outside the generator (see lv20_chained_wood.jl).
    o = T(1)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = Base.Generator(Base.Fix2(LV.lv20_augmented_lagrangian_start, o), 1:N))
    # `h` depends on the size, so it is not a number here -- but it has a
    # symbolic form, so it stays in the recipe and resolves when the model is
    # built.  The constraint reads exactly as it did before.
    EM.@add_con(c, LV.lv20_augmented_lagrangian_constraint(x, h, k, T) for k = 1:N-2)
    EM.@add_obj(c, LV.lv20_augmented_lagrangian_objective(x, l1, l2, l3, i) for i = 1:N÷5)
    return c
end

@inline LV.lv20_augmented_lagrangian_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_augmented_lagrangian_size(N),)

@inline LV.lv20_augmented_lagrangian_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_augmented_lagrangian_recipe(b; kwargs...), LV.lv20_augmented_lagrangian_args(b, N)...; prod = prod)
