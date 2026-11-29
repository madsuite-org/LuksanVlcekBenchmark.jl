function LV.lv25_troesch_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_troesch_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1.0)
    p = LV.lv25_troesch_par
    h = 1 / (N + 1)
    JuMP.@objective(m, Min, LV.lv25_troesch_first(x, h, p) +
        sum(LV.lv25_troesch_mid(x, h, p, k) for k in 2:N-1) + LV.lv25_troesch_last(x, h, p, N))
    return m
end
