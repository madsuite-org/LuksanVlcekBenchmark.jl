function LV.lv25_seven_diagonal_broyden_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_seven_diagonal_broyden_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    p = LV.lv25_seven_diagonal_broyden_p
    K = N ÷ 2
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    JuMP.@objective(m, Min, sum(LV.lv25_seven_diagonal_broyden_objective1(x, j, j > 1, j < N, p) for j in 1:N) +
        sum(LV.lv25_seven_diagonal_broyden_objective2(x, j, K, p) for j in 1:K))
    return m
end
