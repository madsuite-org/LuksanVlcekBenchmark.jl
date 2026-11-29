function LV.lv25_trigonometric_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_trigonometric_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    x0 = LV.lv25_trigonometric_system_start(N)
    JuMP.@variable(m, x[i = 1:N], start = x0[i])
    JuMP.@objective(m, Min, sum(LV.lv25_trigonometric_system_objective(x, j) for j in 1:N÷5))
    return m
end
