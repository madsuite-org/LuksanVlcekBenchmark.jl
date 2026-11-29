function LV.lv25_porous_medium_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_porous_medium_size(N)
    M = LV.lv25_porous_medium_side(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_porous_medium_start((i, N)))
    p = 50 / (M + 1)
    # Neighbour flags: 1 where the neighbour is a variable (as in the ExaModels regions).
    JuMP.@objective(m, Min, sum(LV.lv25_porous_medium_obj(x, M, i, j, p, Int(i > 1), Int(i < M), Int(j > 1), Int(j < M)) for i in 1:M, j in 1:M))
    return m
end
