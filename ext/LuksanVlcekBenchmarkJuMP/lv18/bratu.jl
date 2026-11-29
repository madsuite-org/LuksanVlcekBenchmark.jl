function LV.lv18_bratu_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_bratu_size(N)
    M = LV.lv18_bratu_side(N)
    par = LV.lv18_bratu_par(M)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.0)
    for j in 1:M, i in 1:M
        f = LV.lv18_bratu_center(x, i, j, M, par)
        i > 1 && (f += LV.lv18_bratu_west(x, i, j, M))
        i < M && (f += LV.lv18_bratu_east(x, i, j, M))
        j > 1 && (f += LV.lv18_bratu_south(x, i, j, M))
        j < M && (f += LV.lv18_bratu_north(x, i, j, M))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
