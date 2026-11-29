function LV.lv18_p44_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_p44_size(N)
    M = LV.lv18_p44_side(N)
    h2 = LV.lv18_p44_h2(M)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 1.0)
    for j in 1:M, i in 1:M
        f = LV.lv18_p44_center(x, i, j, M, h2)
        i > 1 && (f += LV.lv18_p44_west(x, i, j, M))
        i < M && (f += LV.lv18_p44_east(x, i, j, M))
        j > 1 && (f += LV.lv18_p44_south(x, i, j, M))
        j < M && (f += LV.lv18_p44_north(x, i, j, M))
        i == 1 && (f += LV.lv18_p44_first(j, M))
        i == M && (f += LV.lv18_p44_last(j, M))
        j == 1 && (f += LV.lv18_p44_first(i, M))
        j == M && (f += LV.lv18_p44_last(i, M))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
