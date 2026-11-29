function LV.lv25_problem206_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem206_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1.0)
    h = 1 / (N + 1)
    if N == 1
        JuMP.@objective(m, Min, LV.lv25_problem206_single(x, h))
    else
        JuMP.@objective(m, Min, LV.lv25_problem206_first(x, h) +
            sum(LV.lv25_problem206_mid(x, h, k) for k in 2:N-1; init = 0) + LV.lv25_problem206_last(x, h, N))
    end
    return m
end
