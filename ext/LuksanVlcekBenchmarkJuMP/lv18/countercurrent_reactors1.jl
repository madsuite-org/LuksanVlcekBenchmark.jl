function LV.lv18_countercurrent_reactors1_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_countercurrent_reactors1_size(N)
    a = LV.lv18_countercurrent_reactors1_a
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_countercurrent_reactors1_start(i))
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors1_first(x, a) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors1_second(x, a) == 0)
    JuMP.@constraint(m, [k = 3:2:N-3], LV.lv18_countercurrent_reactors1_odd(x, a, k) == 0)
    JuMP.@constraint(m, [k = 4:2:N-2], LV.lv18_countercurrent_reactors1_even(x, a, k) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors1_penultimate(x, a, N) == 0)
    JuMP.@constraint(m, LV.lv18_countercurrent_reactors1_last(x, a, N) == 0)
    return m
end
