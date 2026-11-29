function LV.lv25_five_diagonal_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_five_diagonal_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -2)
    JuMP.@objective(m, Min, LV.lv25_five_diagonal_system_first(x) + LV.lv25_five_diagonal_system_second(x) +
        sum(LV.lv25_five_diagonal_system_middle(x, k) for k in 3:N-2) +
        LV.lv25_five_diagonal_system_penultimate(x, N) + LV.lv25_five_diagonal_system_last(x, N))
    return m
end
