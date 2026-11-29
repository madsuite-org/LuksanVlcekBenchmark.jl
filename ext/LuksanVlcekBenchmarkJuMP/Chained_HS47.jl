@inline function LV.Chained_HS47_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.Chained_HS47_size(N)
    It_L1 = LV.Chained_HS47_l1(N)
    It_L2 = LV.Chained_HS47_l2(N)
    It_L3 = LV.Chained_HS47_l3(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], LV.Chained_HS47_start(i))
    end
    JuMP.@constraint(m, [l in It_L1], LV.Chained_HS47_constraint1(x, l) == 0)
    JuMP.@constraint(m, [l in It_L2], LV.Chained_HS47_constraint2(x, l) == 0)
    JuMP.@constraint(m, [l in It_L3], LV.Chained_HS47_constraint3(x, l) == 0)
    JuMP.@objective(m, Min, sum(LV.Chained_HS47_objective(x, i) for i in 1:floor(Int, (N-1)/4)))
    return m
end
