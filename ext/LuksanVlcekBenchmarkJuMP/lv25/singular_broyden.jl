function LV.lv25_singular_broyden_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_singular_broyden_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1)
    JuMP.@objective(m, Min, LV.lv25_singular_broyden_first(x) + sum(LV.lv25_singular_broyden_middle(x, k) for k in 2:N-1) + LV.lv25_singular_broyden_last(x, N))
    return m
end
