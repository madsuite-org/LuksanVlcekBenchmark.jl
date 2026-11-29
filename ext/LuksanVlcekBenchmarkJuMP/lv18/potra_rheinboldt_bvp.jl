function LV.lv18_potra_rheinboldt_bvp_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_potra_rheinboldt_bvp_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    n1 = N ÷ 2
    h = 1 / (n1 + 1)
    JuMP.@variable(m, x[k = 1:N], start = LV.lv18_potra_rheinboldt_bvp_start(k, N))
    for k in 1:N
        f = LV.lv18_potra_rheinboldt_bvp_center(x, k) + (k <= n1 ? LV.lv18_potra_rheinboldt_bvp_first(x, k, n1, h) : LV.lv18_potra_rheinboldt_bvp_second(x, k, n1, h))
        k != 1 && k != n1 + 1 && (f += LV.lv18_potra_rheinboldt_bvp_west(x, k))
        k != n1 && k != N && (f += LV.lv18_potra_rheinboldt_bvp_east(x, k))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
