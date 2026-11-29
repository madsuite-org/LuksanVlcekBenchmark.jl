@inline function LV.lv25_chained_exponential_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_chained_exponential_round, N0)
    EM.@add_var(c, x, N; start = 0.2)
    EM.@add_obj(c, LV.lv25_chained_exponential_first(x))
    EM.@add_obj(c, LV.lv25_chained_exponential_odd(x, i) for i = 2:N-1)
    EM.@add_obj(c, LV.lv25_chained_exponential_even(x, i) for i = 1:N-1)
    return c
end

@inline LV.lv25_chained_exponential_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_chained_exponential_size(N),)

@inline LV.lv25_chained_exponential_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_chained_exponential_recipe(b; kwargs...), LV.lv25_chained_exponential_args(b, N)...; prod = prod)
