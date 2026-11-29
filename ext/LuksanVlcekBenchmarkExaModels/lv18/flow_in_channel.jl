@inline function LV.lv18_flow_in_channel_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_flow_in_channel_round, N0)
    p = T(500) / (N + 2)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_flow_in_channel_start_values, N))
    EM.@add_con(c, LV.lv18_flow_in_channel_first(x, p))
    EM.@add_con(c, LV.lv18_flow_in_channel_second(x, p))
    EM.@add_con(c, LV.lv18_flow_in_channel_middle(x, k, p) for k = 3:N-2)
    EM.@add_con(c, LV.lv18_flow_in_channel_penultimate(x, n, p) for n in N:N)
    EM.@add_con(c, LV.lv18_flow_in_channel_last(x, n, p) for n in N:N)
    return c
end

@inline LV.lv18_flow_in_channel_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_flow_in_channel_size(N),)

@inline LV.lv18_flow_in_channel_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_flow_in_channel_recipe(b; kwargs...), LV.lv18_flow_in_channel_args(b, N)...; prod = prod)
