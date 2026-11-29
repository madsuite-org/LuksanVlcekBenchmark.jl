@inline function LV.lv20_generalized_broyden_tridiagonal_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv20_generalized_broyden_tridiagonal_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[1:N])
    for i in 1:N
        JuMP.set_start_value(x[i], -1.0)
    end
    JuMP.@constraint(m, [k = 1:N-4], LV.lv20_generalized_broyden_tridiagonal_constraint(x, k) == 0)
    JuMP.@objective(m, Min,
        sum(LV.lv20_generalized_broyden_tridiagonal_objective(x, i) for i in 2:N-1) +
        LV.lv20_generalized_broyden_tridiagonal_objective_boundary(x, N)
    )
    return m
end
