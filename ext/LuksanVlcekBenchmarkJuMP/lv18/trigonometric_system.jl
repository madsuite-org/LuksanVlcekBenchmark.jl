function LV.lv18_trigonometric_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_trigonometric_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_trigonometric_system_start(i, N))
    JuMP.@constraint(m, [j = 1:N÷5, r = 1:5], LV.lv18_trigonometric_system_equation(x, j, r) == 0)
    return m
end
