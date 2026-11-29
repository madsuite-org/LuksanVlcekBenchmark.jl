function LV.lv25_toint_quadratic_merging_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_toint_quadratic_merging_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 5)
    JuMP.@objective(m, Min, sum(LV.lv25_toint_quadratic_merging_objective(x, k) for k in 1:2:N-3))
    return m
end
