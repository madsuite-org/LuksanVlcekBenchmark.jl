function LV.lv18_problem212_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_problem212_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 0.5)
    JuMP.@constraint(m, LV.lv18_problem212_first(x) == 0)
    JuMP.@constraint(m, [k = 2:N], LV.lv18_problem212_other(x, k) == 0)
    return m
end
