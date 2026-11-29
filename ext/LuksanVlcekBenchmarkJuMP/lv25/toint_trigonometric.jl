function LV.lv25_toint_trigonometric_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_toint_trigonometric_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    K = N ÷ 2
    JuMP.@variable(m, x[i = 1:N], start = 1.0)
    JuMP.@objective(m, Min, sum(LV.lv25_toint_trigonometric_objective(x, j, j > K ? j - K : j + K, N, min(2, j - 1), min(2, N - j)) for j in 1:N))
    return m
end
