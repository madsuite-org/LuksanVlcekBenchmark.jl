function LV.lv25_variational3_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_variational3_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    h = 1 / (N + 1)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_variational3_start(i, N))
    JuMP.@objective(m, Min, LV.lv25_variational3_objective_end(x, 1, 2, h, 1.0 / 3.0) + sum(LV.lv25_variational3_objective(x, j, h) for j in 2:N-1) +
        LV.lv25_variational3_objective_end(x, N, N - 1, h, exp(2.0) / 3.0))
    return m
end
