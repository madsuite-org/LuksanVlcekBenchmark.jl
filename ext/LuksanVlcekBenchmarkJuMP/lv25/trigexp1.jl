function LV.lv25_trigexp1_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_trigexp1_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0)
    JuMP.@objective(m, Min, LV.lv25_trigexp1_first(x) + sum(LV.lv25_trigexp1_middle(x, k) for k in 2:N-1) + LV.lv25_trigexp1_last(x, N))
    return m
end
