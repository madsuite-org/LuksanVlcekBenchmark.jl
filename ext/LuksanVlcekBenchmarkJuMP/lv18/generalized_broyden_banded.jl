function LV.lv18_generalized_broyden_banded_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_generalized_broyden_banded_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1)
    JuMP.@constraint(m, [k = 1:5], LV.lv18_generalized_broyden_banded_head(x, k) == 0)
    JuMP.@constraint(m, [k = 6:N-1], LV.lv18_generalized_broyden_banded_middle(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_generalized_broyden_banded_last(x, N) == 0)
    return m
end
