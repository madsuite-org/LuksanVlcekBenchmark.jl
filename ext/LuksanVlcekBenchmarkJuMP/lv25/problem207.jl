function LV.lv25_problem207_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem207_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    if N == 1
        JuMP.@objective(m, Min, LV.lv25_problem207_single(x))
    else
        JuMP.@objective(m, Min, LV.lv25_problem207_first(x) +
            sum(LV.lv25_problem207_mid(x, k) for k in 2:N-1; init = 0) + LV.lv25_problem207_last(x, N))
    end
    return m
end
