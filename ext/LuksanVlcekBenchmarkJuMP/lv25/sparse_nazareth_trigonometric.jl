function LV.lv25_sparse_nazareth_trigonometric_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_sparse_nazareth_trigonometric_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    K = N ÷ 2
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_sparse_nazareth_trigonometric_start(i, N))
    JuMP.@objective(m, Min, sum(LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j > K ? j - K : j + K, N, min(2, j - 1), min(2, N - j)) for j in 1:N))
    return m
end
