function LV.lv18_problem202_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_problem202_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 2.0)
    JuMP.@constraint(m, [k = 1:N-1], LV.lv18_problem202_main(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_problem202_last(x, N) == 0)
    return m
end
