function LV.lv25_p69_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_p69_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_p69_start((i, N)))
    h = 1 / (N + 1)
    JuMP.@objective(m, Min, LV.lv25_p69_first(x, h) + sum(LV.lv25_p69_mid(x, h, k) for k in 2:N-1) + LV.lv25_p69_last(x, h, N))
    return m
end
