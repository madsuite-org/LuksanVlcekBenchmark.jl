function LV.lv25_discretized_variational_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_discretized_variational_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h = 1 / (N + 1)
    q = 2 / h
    r = 2 * h
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_discretized_variational_start(i, N))
    JuMP.@objective(m, Min, sum(LV.lv25_discretized_variational_objective(x, j, q, r) for j in 2:N) + LV.lv25_discretized_variational_objective_last(x, N, q, r))
    return m
end
