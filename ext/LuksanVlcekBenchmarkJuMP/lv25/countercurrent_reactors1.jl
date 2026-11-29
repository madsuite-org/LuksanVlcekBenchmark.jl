function LV.lv25_countercurrent_reactors1_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_countercurrent_reactors1_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    a = LV.lv25_countercurrent_reactors1_a
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_countercurrent_reactors1_start(i))
    JuMP.@objective(m, Min, LV.lv25_countercurrent_reactors1_first(x, a) + LV.lv25_countercurrent_reactors1_second(x, a) +
        sum(LV.lv25_countercurrent_reactors1_odd(x, a, k) for k in 3:2:N-3; init = 0.0) +
        sum(LV.lv25_countercurrent_reactors1_even(x, a, k) for k in 4:2:N-2; init = 0.0) +
        LV.lv25_countercurrent_reactors1_penultimate(x, a, N) + LV.lv25_countercurrent_reactors1_last(x, a, N))
    return m
end
