function LV.lv18_trigexp2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_trigexp2_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1)
    JuMP.@constraint(m, LV.lv18_trigexp2_first(x) == 0)
    JuMP.@constraint(m, [k = 3:2:N-2], LV.lv18_trigexp2_odd(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_trigexp2_last(x, N) == 0)
    JuMP.@constraint(m, [k = 2:2:N-1], LV.lv18_trigexp2_even(x, k) == 0)
    return m
end
