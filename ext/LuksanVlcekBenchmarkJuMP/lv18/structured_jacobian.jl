function LV.lv18_structured_jacobian_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_structured_jacobian_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1)
    JuMP.@constraint(m, LV.lv18_structured_jacobian_first(x, N) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_structured_jacobian_middle(x, k, N) == 0)
    JuMP.@constraint(m, LV.lv18_structured_jacobian_last(x, N) == 0)
    return m
end
