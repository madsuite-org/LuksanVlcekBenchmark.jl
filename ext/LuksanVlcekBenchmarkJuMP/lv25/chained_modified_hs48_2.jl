function LV.lv25_chained_modified_hs48_2_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_chained_modified_hs48_2_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1)
    JuMP.@objective(m, Min, sum(LV.lv25_chained_modified_hs48_2_objective(x, k) for k in 1:3:N-4))
    return m
end
