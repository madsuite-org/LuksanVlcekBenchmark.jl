function LV.lv18_swirling_flow_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_swirling_flow_size(N)
    M = N ÷ 2
    p = LV.lv18_swirling_flow_p
    h = 1 / (M + 1)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_swirling_flow_start(i, N))
    JuMP.@constraint(m, LV.lv18_swirling_flow_f1(x, M, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_swirling_flow_f2(x, M, p, h) == 0)
    JuMP.@constraint(m, [k = 3:M-2], LV.lv18_swirling_flow_fmiddle(x, k, M, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_swirling_flow_fpenultimate(x, M, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_swirling_flow_flast(x, M, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_swirling_flow_g1(x, M, p, h) == 0)
    JuMP.@constraint(m, [j = 2:M-1], LV.lv18_swirling_flow_gmiddle(x, j, M, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_swirling_flow_glast(x, M, p, h) == 0)
    return m
end
