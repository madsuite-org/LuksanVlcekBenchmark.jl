function LV.lv25_sparse_exponential_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_sparse_exponential_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_sparse_exponential_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_sparse_exponential_objective(x, k) for k in 0:2:N-4))
    return m
end
