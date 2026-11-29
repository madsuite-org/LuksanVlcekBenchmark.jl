function LV.lv18_problem207_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_problem207_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = -1.0)
    JuMP.@constraint(m, LV.lv18_problem207_center(x, 1) + LV.lv18_problem207_east(x, 1) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_problem207_center(x, k) + LV.lv18_problem207_west(x, k) + LV.lv18_problem207_east(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_problem207_center(x, N) + LV.lv18_problem207_west(x, N) == 0)
    return m
end
