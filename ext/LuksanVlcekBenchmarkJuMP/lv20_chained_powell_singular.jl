@inline function LV.lv20_chained_powell_singular_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv20_chained_powell_singular_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], LV.lv20_chained_powell_singular_start(i))
    end
    JuMP.@constraint(m, LV.lv20_chained_powell_singular_constraint1(x) == 0)
    JuMP.@constraint(m, LV.lv20_chained_powell_singular_constraint2(x, N) == 0)
    JuMP.@objective(m, Min, sum(LV.lv20_chained_powell_singular_objective(x, i) for i in 1:N÷2-1))
    return m
end
