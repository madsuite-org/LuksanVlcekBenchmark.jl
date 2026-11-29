function LV.lv25_chained_freudenstein_roth_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_chained_freudenstein_roth_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    x0 = LV.lv25_chained_freudenstein_roth_start(N)
    JuMP.@variable(m, x[i = 1:N], start = x0[i])
    JuMP.@objective(m, Min, sum(LV.lv25_chained_freudenstein_roth_objective(x, i) for i in 1:N-1))
    return m
end
