function LV.lv18_poisson2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_poisson2_size(N)
    M = LV.lv18_poisson2_side(N)
    par = LV.lv18_poisson2_par(M)
    p = pi
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.0)
    for j in 1:M, i in 1:M
        k = i + (j - 1) * M
        f = LV.lv18_poisson2_center(x, i, j, M, par, p)
        for (t, d) in ((i, 1), (j, M))
            f += t == 1 ? LV.lv18_poisson2_first(x, k, d, M, par, p) :
                 t == M ? LV.lv18_poisson2_last(x, k, d, M, par, p) :
                 LV.lv18_poisson2_middle(x, k, d, M, par, p)
        end
        JuMP.@constraint(m, f == 0)
    end
    return m
end
