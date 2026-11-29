function LV.lv25_discrete_boundary_value_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_discrete_boundary_value_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h = 1 / (N + 1)
    q = h^2 / 2
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_discrete_boundary_value_start(i, N))
    JuMP.@objective(m, Min, sum(LV.lv25_discrete_boundary_value_objective(x, j, h, q, j > 1, j < N) for j in 1:N))
    return m
end
