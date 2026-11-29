@inline function LV.lv25_variational2_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_variational2_round, N0)
    h = one(T) / (N + 1)
    # `(i, N)` pairs: the start depends on the size.
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_variational2_start, Base.Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_variational2_objective_end(x, j, j + 1, h) for j = 1:1)
    EM.@add_obj(c, LV.lv25_variational2_objective(x, j, h) for j = 2:N-1)
    EM.@add_obj(c, LV.lv25_variational2_objective_end(x, j, j - 1, h) for j = N:N)
    return c
end

@inline LV.lv25_variational2_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_variational2_size(N),)

@inline LV.lv25_variational2_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_variational2_recipe(b; kwargs...), LV.lv25_variational2_args(b, N)...; prod = prod)
