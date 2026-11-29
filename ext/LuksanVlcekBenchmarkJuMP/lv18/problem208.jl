function LV.lv18_problem208_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_problem208_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = -1.0)
    JuMP.@constraint(m, [k = 1:N], LV.lv18_problem208_center(x, k) +
        sum(LV.lv18_problem208_neighbour(x, k, d) for d in -3:3 if d != 0 && 1 <= k + d <= N) == 0)
    return m
end
