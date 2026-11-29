function LV.lv18_extended_powell_badly_scaled_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_extended_powell_badly_scaled_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_extended_powell_badly_scaled_start(i))
    JuMP.@constraint(m, [k = 1:2:N-1], LV.lv18_extended_powell_badly_scaled_odd(x, k) == 0)
    JuMP.@constraint(m, [k = 2:2:N], LV.lv18_extended_powell_badly_scaled_even(x, k) == 0)
    return m
end
