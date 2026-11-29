function LV.lv25_chained_serpentine_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_chained_serpentine_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -0.8)
    JuMP.@objective(m, Min, sum(LV.lv25_chained_serpentine_objective(x, i) for i in 1:N-1))
    return m
end
