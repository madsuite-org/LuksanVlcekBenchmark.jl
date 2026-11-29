function LV.lv18_seven_diagonal_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_seven_diagonal_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -3)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_first(x) == 0)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_second(x) == 0)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_third(x) == 0)
    JuMP.@constraint(m, [k = 4:N-3], LV.lv18_seven_diagonal_system_middle(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_antepenultimate(x, N) == 0)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_penultimate(x, N) == 0)
    JuMP.@constraint(m, LV.lv18_seven_diagonal_system_last(x, N) == 0)
    return m
end
