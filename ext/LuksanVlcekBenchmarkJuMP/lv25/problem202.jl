function LV.lv25_problem202_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem202_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 2.0)
    JuMP.@objective(m, Min, sum(LV.lv25_problem202_mid(x, k) for k in 1:N-1; init = 0) + LV.lv25_problem202_last(x, N))
    return m
end
