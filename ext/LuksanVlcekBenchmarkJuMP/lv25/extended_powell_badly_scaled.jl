function LV.lv25_extended_powell_badly_scaled_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_extended_powell_badly_scaled_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_extended_powell_badly_scaled_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_extended_powell_badly_scaled_objective(x, k) for k in 1:2:N-1))
    return m
end
