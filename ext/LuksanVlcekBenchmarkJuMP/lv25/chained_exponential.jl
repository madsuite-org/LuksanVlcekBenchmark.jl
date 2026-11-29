function LV.lv25_chained_exponential_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_chained_exponential_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 0.2)
    JuMP.@objective(m, Min, LV.lv25_chained_exponential_first(x) +
        sum(LV.lv25_chained_exponential_odd(x, i) for i in 2:N-1; init = 0.0) +
        sum(LV.lv25_chained_exponential_even(x, i) for i in 1:N-1))
    return m
end
