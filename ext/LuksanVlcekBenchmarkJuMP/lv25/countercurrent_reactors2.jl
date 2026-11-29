function LV.lv25_countercurrent_reactors2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_countercurrent_reactors2_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    a = LV.lv25_countercurrent_reactors2_a
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_countercurrent_reactors2_start(i))
    JuMP.@objective(m, Min, LV.lv25_countercurrent_reactors2_first(x, a) + LV.lv25_countercurrent_reactors2_second(x, a) +
        LV.lv25_countercurrent_reactors2_third(x, a) + sum(LV.lv25_countercurrent_reactors2_middle(x, k) for k in 4:N-2) +
        LV.lv25_countercurrent_reactors2_penultimate(x, N) + LV.lv25_countercurrent_reactors2_last(x, N))
    return m
end
