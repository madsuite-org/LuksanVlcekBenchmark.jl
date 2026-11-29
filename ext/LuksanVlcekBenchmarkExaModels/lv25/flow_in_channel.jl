@inline function LV.lv25_flow_in_channel_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_flow_in_channel_round, N0)
    p = 500 * one(T) / (N + 2)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_flow_in_channel_start, Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_flow_in_channel_first(x, p))
    EM.@add_obj(c, LV.lv25_flow_in_channel_second(x, p))
    EM.@add_obj(c, LV.lv25_flow_in_channel_mid(x, p, k) for k = 3:N-2)
    EM.@add_obj(c, LV.lv25_flow_in_channel_penultimate(x, p, n) for n in N:N)
    EM.@add_obj(c, LV.lv25_flow_in_channel_last(x, p, n) for n in N:N)
    return c
end

@inline LV.lv25_flow_in_channel_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_flow_in_channel_size(N),)

@inline LV.lv25_flow_in_channel_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_flow_in_channel_recipe(b; kwargs...), LV.lv25_flow_in_channel_args(b, N)...; prod = prod)
