function LV.lv18_problem213_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_problem213_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    s = (1 / (N + 1))^2
    JuMP.@variable(m, x[k = 1:N], start = 1.0)
    JuMP.@constraint(m, LV.lv18_problem213_center(x, 1, s) + LV.lv18_problem213_east(x, 1) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_problem213_west(x, k) + LV.lv18_problem213_center(x, k, s) + LV.lv18_problem213_east(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_problem213_west(x, N) + LV.lv18_problem213_center(x, N, s) + LV.lv18_problem213_boundary(x, N) == 0)
    return m
end
