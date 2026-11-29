function LV.lv18_troesch_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_troesch_size(N)
    p = LV.lv18_troesch_p
    h = 1 / (N + 1)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1)
    JuMP.@constraint(m, LV.lv18_troesch_first(x, p, h) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_troesch_middle(x, k, p, h) == 0)
    JuMP.@constraint(m, LV.lv18_troesch_last(x, N, p, h) == 0)
    return m
end
