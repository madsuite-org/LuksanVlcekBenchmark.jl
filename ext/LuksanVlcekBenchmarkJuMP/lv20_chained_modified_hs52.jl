@inline function LV.lv20_chained_modified_hs52_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv20_chained_modified_hs52_size(N)
    It_L1 = LV.lv20_chained_modified_hs52_l1(N)
    It_L2 = LV.lv20_chained_modified_hs52_l2(N)
    It_L3 = LV.lv20_chained_modified_hs52_l3(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], LV.lv20_chained_modified_hs52_start(i))
    end
    JuMP.@constraint(m, [l in It_L1], LV.lv20_chained_modified_hs52_constraint1(x, l) == 0)
    JuMP.@constraint(m, [l in It_L2], LV.lv20_chained_modified_hs52_constraint2(x, l) == 0)
    JuMP.@constraint(m, [l in It_L3], LV.lv20_chained_modified_hs52_constraint3(x, l) == 0)
    JuMP.@objective(m, Min, sum(LV.lv20_chained_modified_hs52_objective(x, i) for i in 1:floor(Int, (N-1)/4)))
    return m
end
