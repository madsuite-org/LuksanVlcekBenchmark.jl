function LV.lv18_brent_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_brent_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 10)
    JuMP.@constraint(m, LV.lv18_brent_first(x) == 0)
    JuMP.@constraint(m, [k = 2:N-1], LV.lv18_brent_middle(x, k) == 0)
    JuMP.@constraint(m, LV.lv18_brent_last(x, N) == 0)
    return m
end
