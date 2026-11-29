function LV.lv18_discrete_boundary_value_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_discrete_boundary_value_size(N)
    h = 1 / (N + 1)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_discrete_boundary_value_start(i, N))
    JuMP.@constraint(m, LV.lv18_discrete_boundary_value_first(x, h) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_discrete_boundary_value_middle(x, k, h) == 0)
    JuMP.@constraint(m, LV.lv18_discrete_boundary_value_last(x, N, h) == 0)
    return m
end
