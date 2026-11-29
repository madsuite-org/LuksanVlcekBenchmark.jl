function LV.lv25_driven_cavity_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_driven_cavity_size(N)
    M = LV.lv25_driven_cavity_side(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.0)
    p = LV.lv25_driven_cavity_par
    h = 0.5 / (M + 2)
    # Neighbour flags: 1 where the neighbour is a variable (as in the ExaModels regions).
    JuMP.@objective(m, Min, sum(LV.lv25_driven_cavity_obj(x, M, i, j, p, h, Int(i > 2), Int(i > 1), Int(i < M), Int(i < M - 1),
        Int(j > 2), Int(j > 1), Int(j < M), Int(j < M - 1)) for i in 1:M, j in 1:M))
    return m
end
