function LV.lv18_countercurrent_reactors2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_countercurrent_reactors2_size(N)
    a = LV.lv18_countercurrent_reactors2_a
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_countercurrent_reactors2_start(i))
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors2_first(x, a) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors2_second(x, a) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors2_third(x, a) == 0)
    JuMP.@constraint(m, [k = 4:N-2], LV.lv18_countercurrent_reactors2_middle(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors2_penultimate(x, N) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors2_last(x, N) == 0)
    return m
end
