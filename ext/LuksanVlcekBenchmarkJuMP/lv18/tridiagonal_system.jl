function LV.lv18_tridiagonal_system_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_tridiagonal_system_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 12)
    JuMP.@constraint(m, LV.lv18_tridiagonal_system_first(x) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_tridiagonal_system_middle(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_tridiagonal_system_last(x, N) == 0)
    return m
end
