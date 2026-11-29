function LV.lv25_problem201_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem201_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_problem201_start(i, N))
    JuMP.@objective(m, Min, LV.lv25_problem201_objective_first(x) + sum(LV.lv25_problem201_objective(x, k) for k in 2:N; init = 0))
    return m
end
