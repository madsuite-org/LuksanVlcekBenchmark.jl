@inline function LV.lv25_variational5_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_variational5_round, N0)
    h = one(T) / (N + 1)
    # `(i, N)` pairs: the start depends on the size.
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_variational5_start, Base.Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_variational5_objective_first(x, j, h) for j = 1:1)
    EM.@add_obj(c, LV.lv25_variational5_objective(x, j, h) for j = 2:N-1)
    EM.@add_obj(c, LV.lv25_variational5_objective_last(x, j, h) for j = N:N)
    return c
end

@inline LV.lv25_variational5_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_variational5_size(N),)

@inline LV.lv25_variational5_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_variational5_recipe(b; kwargs...), LV.lv25_variational5_args(b, N)...; prod = prod)
