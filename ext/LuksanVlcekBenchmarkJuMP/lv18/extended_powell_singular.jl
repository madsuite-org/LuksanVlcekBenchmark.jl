function LV.lv18_extended_powell_singular_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_extended_powell_singular_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv18_extended_powell_singular_start(i))
    JuMP.@constraint(m, [k = 1:4:N-3], LV.lv18_extended_powell_singular_eq1(x, k) == 0)
    JuMP.@constraint(m, [k = 2:4:N-2], LV.lv18_extended_powell_singular_eq2(x, k) == 0)
    JuMP.@constraint(m, [k = 3:4:N-1], LV.lv18_extended_powell_singular_eq3(x, k) == 0)
    JuMP.@constraint(m, [k = 4:4:N], LV.lv18_extended_powell_singular_eq4(x, k) == 0)
    return m
end
