@inline function LV.lv18_discrete_boundary_value_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_discrete_boundary_value_round, N0)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_discrete_boundary_value_start_values, N))
    EM.@add_con(c, LV.lv18_discrete_boundary_value_first(x, h))
    EM.@add_con(c, LV.lv18_discrete_boundary_value_middle(x, k, h) for k = 2:N-1)
    EM.@add_con(c, LV.lv18_discrete_boundary_value_last(x, n, h) for n in N:N)
    return c
end

@inline LV.lv18_discrete_boundary_value_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_discrete_boundary_value_size(N),)

@inline LV.lv18_discrete_boundary_value_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_discrete_boundary_value_recipe(b; kwargs...), LV.lv18_discrete_boundary_value_args(b, N)...; prod = prod)
