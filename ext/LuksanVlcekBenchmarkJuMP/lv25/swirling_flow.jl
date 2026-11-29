function LV.lv25_swirling_flow_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_swirling_flow_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_swirling_flow_start((i, N)))
    M = N ÷ 2
    p = LV.lv25_swirling_flow_par
    h = 1 / (M + 1)
    # f_j = x_j and g_j = x_{M+j}, both 0 outside 1:M (as in the ExaModels rows).
    f(j) = 1 <= j <= M ? x[j] : 0
    g(j) = 1 <= j <= M ? x[M+j] : 0
    cb(j) = j == 1 || j == M ? 1 : 0
    JuMP.@objective(m, Min,
        sum(LV.lv25_swirling_flow_f(f(k), f(k-2), f(k-1), f(k+1), f(k+2), g(k), g(k-1), g(k+1), cb(k), p, h) for k in 1:M) +
        sum(LV.lv25_swirling_flow_g(g(j), g(j-1), g(j+1), f(j), f(j-1), f(j+1), cb(j), p, h) for j in 1:M))
    return m
end
