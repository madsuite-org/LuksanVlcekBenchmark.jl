function LV.lv18_p34_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_p34_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h2 = (1 / (N + 1))^2
    JuMP.@variable(m, x[k = 1:N], start = 0.0)
    JuMP.@constraint(m, LV.lv18_p34_center(x, 1, h2) + LV.lv18_p34_east(x, 1) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_p34_west(x, k) + LV.lv18_p34_center(x, k, h2) + LV.lv18_p34_east(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_p34_west(x, N) + LV.lv18_p34_center(x, N, h2) == 0)
    return m
end
