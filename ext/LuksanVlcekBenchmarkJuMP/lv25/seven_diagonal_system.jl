function LV.lv25_seven_diagonal_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_seven_diagonal_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -3)
    JuMP.@objective(m, Min, LV.lv25_seven_diagonal_system_first(x) + LV.lv25_seven_diagonal_system_second(x) +
        LV.lv25_seven_diagonal_system_third(x) + sum(LV.lv25_seven_diagonal_system_middle(x, k) for k in 4:N-3) +
        LV.lv25_seven_diagonal_system_antepenultimate(x, N) + LV.lv25_seven_diagonal_system_penultimate(x, N) +
        LV.lv25_seven_diagonal_system_last(x, N))
    return m
end
