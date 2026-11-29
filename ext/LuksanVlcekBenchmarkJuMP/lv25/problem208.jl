function LV.lv25_problem208_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_problem208_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = -1.0)
    # Out-of-band neighbours are 0 (as in the ExaModels rows).
    xb(j) = 1 <= j <= N ? x[j] : 0
    JuMP.@objective(m, Min, sum(LV.lv25_problem208_obj(x[k], xb(k-3), xb(k-2), xb(k-1), xb(k+1), xb(k+2), xb(k+3)) for k in 1:N))
    return m
end
