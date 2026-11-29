function LV.lv25_extended_cragg_levy_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_extended_cragg_levy_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_extended_cragg_levy_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_extended_cragg_levy_objective(x, k) for k in 1:4:N-3))
    return m
end
