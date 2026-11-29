function LV.lv18_flow_in_channel_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_flow_in_channel_size(N)
    p = 500 / (N + 2)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_flow_in_channel_start(i, N))
    JuMP.@constraint(m, LV.lv18_flow_in_channel_first(x, p) == 0)
    JuMP.@constraint(m, LV.lv18_flow_in_channel_second(x, p) == 0)
    JuMP.@constraint(m, [k = 3:N-2], LV.lv18_flow_in_channel_middle(x, k, p) == 0)
    JuMP.@constraint(m, LV.lv18_flow_in_channel_penultimate(x, N, p) == 0)
    JuMP.@constraint(m, LV.lv18_flow_in_channel_last(x, N, p) == 0)
    return m
end
