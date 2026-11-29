@inline function LV.Chained_HS46_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.Chained_HS46_size(N)
    It_L1 = LV.Chained_HS46_l1(N)
    It_L2 = LV.Chained_HS46_l2(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], LV.Chained_HS46_start(i))
    end
    JuMP.@constraint(m, [l in It_L2], LV.Chained_HS46_constraint1(x, l) == 0)
    JuMP.@constraint(m, [l in It_L1], LV.Chained_HS46_constraint2(x, l) == 0)
    JuMP.@objective(m, Min, sum(LV.Chained_HS46_objective(x, i) for i in 1:floor(Int, (N-2)/3)))
    return m
end
