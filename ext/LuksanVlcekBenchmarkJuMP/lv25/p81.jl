function LV.lv25_p81_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_p81_size(N)
    M = LV.lv25_p81_side(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1.0)
    h = 1 / (M + 1)
    # Neighbour flags: 1 where the neighbour is a variable (as in the ExaModels regions).
    JuMP.@objective(m, Min, sum(LV.lv25_p81_obj(x, M, i, j, h, Int(i > 1), Int(i < M), Int(j > 1), Int(j < M)) for i in 1:M, j in 1:M))
    return m
end
