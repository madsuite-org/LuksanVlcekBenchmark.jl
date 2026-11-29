@inline function LV.lv25_p70_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_p70_round, N0)
    h = one(T) / (N + 1)
    ks = EM.ArgNode1(LV.lv25_p70_split, N)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_p70_start, Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_p70_first(x, h))
    EM.@add_obj(c, LV.lv25_p70_mid(x, h, -1, k) for k = 2:ks)
    EM.@add_obj(c, LV.lv25_p70_mid(x, h, 1, k) for k = ks+1:N-1)
    EM.@add_obj(c, LV.lv25_p70_last(x, h, n) for n in N:N)
    return c
end

@inline LV.lv25_p70_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_p70_size(N),)

@inline LV.lv25_p70_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_p70_recipe(b; kwargs...), LV.lv25_p70_args(b, N)...; prod = prod)
