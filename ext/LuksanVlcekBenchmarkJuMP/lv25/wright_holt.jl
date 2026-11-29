function LV.lv25_wright_holt_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_wright_holt_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_wright_holt_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_wright_holt_objective(x, d.i, d.j, d.a, d.b, d.c) for d in LV.lv25_wright_holt_terms(N)))
    return m
end
