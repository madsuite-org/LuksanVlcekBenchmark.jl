@inline function LV.lv25_discretized_variational_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_discretized_variational_round, N0)
    h = one(T) / (N + 1)
    q = 2 / h
    r = 2 * h
    # `(i, N)` pairs: the start depends on the size.
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_discretized_variational_start, Base.Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_discretized_variational_objective(x, j, q, r) for j = 2:N)
    EM.@add_obj(c, LV.lv25_discretized_variational_objective_last(x, n, q, r) for n = N:N)
    return c
end

@inline LV.lv25_discretized_variational_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_discretized_variational_size(N),)

@inline LV.lv25_discretized_variational_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_discretized_variational_recipe(b; kwargs...), LV.lv25_discretized_variational_args(b, N)...; prod = prod)
