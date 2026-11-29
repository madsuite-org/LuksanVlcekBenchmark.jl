function LV.lv18_poisson1_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_poisson1_size(N)
    M = LV.lv18_poisson1_side(N)
    par = LV.lv18_poisson1_par(M)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    for j in 1:M, i in 1:M
        f = LV.lv18_poisson1_center(x, i, j, M, par)
        i == 1 && (f += LV.lv18_poisson1_low_boundary())
        i > 1 && (f += LV.lv18_poisson1_west(x, i, j, M))
        i < M && (f += LV.lv18_poisson1_east(x, i, j, M))
        i == M && (f += LV.lv18_poisson1_high_boundary(j, M))
        j == 1 && (f += LV.lv18_poisson1_low_boundary())
        j > 1 && (f += LV.lv18_poisson1_south(x, i, j, M))
        j < M && (f += LV.lv18_poisson1_north(x, i, j, M))
        j == M && (f += LV.lv18_poisson1_high_boundary(i, M))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
