function LV.lv25_poisson2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_poisson2_size(N)
    M = LV.lv25_poisson2_side(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.0)
    p = 1 / (M + 1)^2
    # Neighbour flags: 1 where the neighbour is a variable (as in the ExaModels regions).
    JuMP.@objective(m, Min, sum(LV.lv25_poisson2_obj(x, M, i, j, p, Int(i > 1), Int(i < M), Int(j > 1), Int(j < M)) for i in 1:M, j in 1:M))
    return m
end
