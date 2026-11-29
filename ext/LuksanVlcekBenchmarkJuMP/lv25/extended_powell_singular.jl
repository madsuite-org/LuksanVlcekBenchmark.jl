function LV.lv25_extended_powell_singular_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_extended_powell_singular_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_extended_powell_singular_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_extended_powell_singular_objective(x, i) for i in 1:N÷4))
    return m
end
