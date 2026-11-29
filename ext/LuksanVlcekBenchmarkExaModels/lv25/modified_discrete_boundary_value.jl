@inline function LV.lv25_modified_discrete_boundary_value_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_modified_discrete_boundary_value_round, N0)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv25_modified_discrete_boundary_value_start, N))
    h = one(T) / (N + 1)
    q = h * h / 2
    EM.@add_obj(c, LV.lv25_modified_discrete_boundary_value_first(x, h, q))
    EM.@add_obj(c, LV.lv25_modified_discrete_boundary_value_middle(x, k, h, q) for k = 2:N-1)
    EM.@add_obj(c, LV.lv25_modified_discrete_boundary_value_last(x, n, h, q) for n in N:N)
    return c
end

@inline LV.lv25_modified_discrete_boundary_value_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_modified_discrete_boundary_value_size(N),)

@inline LV.lv25_modified_discrete_boundary_value_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_modified_discrete_boundary_value_recipe(b; kwargs...), LV.lv25_modified_discrete_boundary_value_args(b, N)...; prod = prod)
