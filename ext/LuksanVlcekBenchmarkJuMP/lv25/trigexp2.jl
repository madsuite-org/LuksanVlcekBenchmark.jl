function LV.lv25_trigexp2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_trigexp2_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1)
    JuMP.@objective(m, Min, LV.lv25_trigexp2_first(x) + sum(LV.lv25_trigexp2_odd(x, k) for k in 3:2:N-2; init = 0.0) +
        LV.lv25_trigexp2_last(x, N) + sum(LV.lv25_trigexp2_even(x, k) for k in 2:2:N-1))
    return m
end
