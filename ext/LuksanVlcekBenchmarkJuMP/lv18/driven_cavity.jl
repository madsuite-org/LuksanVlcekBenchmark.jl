function LV.lv18_driven_cavity_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_driven_cavity_size(N)
    M = LV.lv18_driven_cavity_side(N)
    h = LV.lv18_driven_cavity_h(M)
    q = LV.lv18_driven_cavity_par / 4
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 0.0)
    for j in 1:M, i in 1:M
        k = i + (j - 1) * M
        vi = Val(LV.lv18_driven_cavity_class(i, M))
        vj = Val(LV.lv18_driven_cavity_class(j, M))
        f = LV.lv18_driven_cavity_center(x, k) + LV.lv18_driven_cavity_rest(x, k, M, h, q, vi, vj)
        JuMP.@constraint(m, f == 0)
    end
    return m
end
