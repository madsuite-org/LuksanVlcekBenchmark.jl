@inline function LV.lv18_structured_jacobian_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_structured_jacobian_round, N0)
    EM.@add_var(c, x, N; start = -1)
    EM.@add_con(c, LV.lv18_structured_jacobian_first(x, n) for n in N:N)
    # Each interior row also reads the last index, so it is paired with N.
    EM.@add_con(c, LV.lv18_structured_jacobian_middle(x, k, n) for (k, n) in Iterators.product(2:N-1, N:N))
    EM.@add_con(c, LV.lv18_structured_jacobian_last(x, n) for n in N:N)
    return c
end

@inline LV.lv18_structured_jacobian_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_structured_jacobian_size(N),)

@inline LV.lv18_structured_jacobian_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_structured_jacobian_recipe(b; kwargs...), LV.lv18_structured_jacobian_args(b, N)...; prod = prod)
