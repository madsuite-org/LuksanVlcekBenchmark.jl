function LV.lv25_modified_discrete_boundary_value_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_modified_discrete_boundary_value_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    x0 = LV.lv25_modified_discrete_boundary_value_start(N)
    h = 1 / (N + 1)
    q = h * h / 2
    JuMP.@variable(m, x[i = 1:N], start = x0[i])
    JuMP.@objective(m, Min, LV.lv25_modified_discrete_boundary_value_first(x, h, q) +
        sum(LV.lv25_modified_discrete_boundary_value_middle(x, k, h, q) for k in 2:N-1) +
        LV.lv25_modified_discrete_boundary_value_last(x, N, h, q))
    return m
end
