@inline function LV.lv20_chained_modified_hs53_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv20_chained_modified_hs53_size(N)
    It_L1 = LV.lv20_chained_modified_hs53_l1(N)
    It_L2 = LV.lv20_chained_modified_hs53_l2(N)
    It_L3 = LV.lv20_chained_modified_hs53_l3(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], LV.lv20_chained_modified_hs53_start(i))
    end
    JuMP.@constraint(m, [l in It_L1], LV.lv20_chained_modified_hs53_constraint1(x, l) == 0)
    JuMP.@constraint(m, [l in It_L2], LV.lv20_chained_modified_hs53_constraint2(x, l) == 0)
    JuMP.@constraint(m, [l in It_L3], LV.lv20_chained_modified_hs53_constraint3(x, l) == 0)
    JuMP.@objective(m, Min, sum(LV.lv20_chained_modified_hs53_objective(x, i) for i in 1:floor(Int, (N-1)/4)))
    return m
end
