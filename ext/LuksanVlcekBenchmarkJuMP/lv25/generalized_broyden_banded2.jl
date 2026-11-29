function LV.lv25_generalized_broyden_banded2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_generalized_broyden_banded2_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    JuMP.@objective(m, Min, sum(LV.lv25_generalized_broyden_banded2_objective(x, j, min(5, j - 1), min(1, N - j)) for j in 1:N))
    return m
end
