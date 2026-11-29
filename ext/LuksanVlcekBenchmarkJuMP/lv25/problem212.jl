function LV.lv25_problem212_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem212_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.5)
    JuMP.@objective(m, Min, LV.lv25_problem212_first(x) + sum(LV.lv25_problem212_rest(x, k) for k in 2:N; init = 0))
    return m
end
