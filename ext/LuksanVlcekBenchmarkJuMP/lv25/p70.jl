function LV.lv25_p70_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_p70_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_p70_start((i, N)))
    h = 1 / (N + 1)
    ks = LV.lv25_p70_split(N)
    JuMP.@objective(m, Min, LV.lv25_p70_first(x, h) +
        sum(LV.lv25_p70_mid(x, h, -1, k) for k in 2:ks; init = 0) +
        sum(LV.lv25_p70_mid(x, h, 1, k) for k in ks+1:N-1; init = 0) + LV.lv25_p70_last(x, h, N))
    return m
end
