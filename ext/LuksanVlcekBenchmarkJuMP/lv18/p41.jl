function LV.lv18_p41_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_p41_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h2 = (1 / (N + 1))^2
    s = LV.lv18_p41_split(N)
    JuMP.@variable(m, x[k = 1:N], start = 1.0)
    for k in 1:N
        f = LV.lv18_p41_center(x, k, N, h2)
        k > 1 && (f += LV.lv18_p41_west(x, k))
        k < N && (f += LV.lv18_p41_east(x, k))
        f += LV.lv18_p41_constant(k, k <= s ? h2 * LV.lv18_p41_ca : -h2 * LV.lv18_p41_cb)
        k == 1 && (f += LV.lv18_p41_constant(k, -LV.lv18_p41_al))
        k == N && (f += LV.lv18_p41_constant(k, -LV.lv18_p41_be))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
