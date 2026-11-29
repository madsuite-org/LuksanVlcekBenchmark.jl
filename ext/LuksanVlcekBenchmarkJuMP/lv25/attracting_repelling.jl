function LV.lv25_attracting_repelling_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_attracting_repelling_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_attracting_repelling_start(i))
    JuMP.@objective(m, Min, LV.lv25_attracting_repelling_first(x) + sum(LV.lv25_attracting_repelling_even(x, i) for i in 1:N-1) +
        sum(LV.lv25_attracting_repelling_odd(x, i) for i in 1:N-2))
    return m
end
