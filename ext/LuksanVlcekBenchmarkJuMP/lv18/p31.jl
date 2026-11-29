function LV.lv18_p31_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_p31_size(N)
    h = 1 / (N + 1)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = LV.lv18_p31_start(k, N))
    JuMP.@constraint(m, LV.lv18_p31_center(x, 1, h) + LV.lv18_p31_east(x, 1) == 0)
    JuMP.@constraint(m, [k = 2:N-1],
        LV.lv18_p31_center(x, k, h) + LV.lv18_p31_west(x, k) + LV.lv18_p31_east(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_p31_center(x, N, h) + LV.lv18_p31_west(x, N) == 0)
    return m
end
