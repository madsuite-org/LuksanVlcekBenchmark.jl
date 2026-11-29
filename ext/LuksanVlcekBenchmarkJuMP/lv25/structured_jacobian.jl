function LV.lv25_structured_jacobian_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_structured_jacobian_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1)
    JuMP.@objective(m, Min, LV.lv25_structured_jacobian_first(x, N) + sum(LV.lv25_structured_jacobian_middle(x, k, N) for k in 2:N-1) +
        LV.lv25_structured_jacobian_last(x, N))
    return m
end
