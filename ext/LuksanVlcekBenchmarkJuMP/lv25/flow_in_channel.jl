function LV.lv25_flow_in_channel_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_flow_in_channel_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_flow_in_channel_start((i, N)))
    p = 500 / (N + 2)
    JuMP.@objective(m, Min, LV.lv25_flow_in_channel_first(x, p) + LV.lv25_flow_in_channel_second(x, p) +
        sum(LV.lv25_flow_in_channel_mid(x, p, k) for k in 3:N-2) +
        LV.lv25_flow_in_channel_penultimate(x, p, N) + LV.lv25_flow_in_channel_last(x, p, N))
    return m
end
