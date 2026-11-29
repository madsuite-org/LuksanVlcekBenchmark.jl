function LV.lv25_generalized_broyden_tridiagonal_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_generalized_broyden_tridiagonal_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    p = LV.lv25_generalized_broyden_tridiagonal_p
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    JuMP.@objective(m, Min, sum(LV.lv25_generalized_broyden_tridiagonal_objective(x, j, j > 1, j < N, p) for j in 1:N))
    return m
end
