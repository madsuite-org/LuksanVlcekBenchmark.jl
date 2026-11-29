function LV.lv18_ascher_russel_bvp_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_ascher_russel_bvp_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h = 1 / (N + 1)
    t = 2 * h^2
    JuMP.@variable(m, x[k = 1:N], start = 1.0)
    JuMP.@constraint(m, LV.lv18_ascher_russel_bvp_first(x, h, t) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_ascher_russel_bvp_middle(x, k, h, t) == 0)
    JuMP.@constraint(m, LV.lv18_ascher_russel_bvp_last(x, N, h, t) == 0)
    return m
end
