function LV.lv18_porous_medium_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_porous_medium_size(N)
    M = LV.lv18_porous_medium_side(N)
    par = LV.lv18_porous_medium_par(M)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = LV.lv18_porous_medium_start(mod1(k, M), cld(k, M), M))
    for j in 1:M, i in 1:M
        k = i + (j - 1) * M
        f = LV.lv18_porous_medium_center(x, k)
        f += i == 1 ? LV.lv18_porous_medium_ifirst(x, k, par) :
             i == M ? LV.lv18_porous_medium_ilast(x, k, par) : LV.lv18_porous_medium_imiddle(x, k, par)
        f += j == 1 ? LV.lv18_porous_medium_jfirst(x, k, M) :
             j == M ? LV.lv18_porous_medium_jlast(x, k, M) : LV.lv18_porous_medium_jmiddle(x, k, M)
        i == 1 && j == 1 && (f += LV.lv18_porous_medium_corner(x, k, M, par))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
