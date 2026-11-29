function LV.lv25_potra_rheinboldt_bvp_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_potra_rheinboldt_bvp_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_potra_rheinboldt_bvp_start((i, N)))
    M = N ÷ 2
    h = 1 / (M + 1)
    # Neighbours outside each half are 0 (as in the ExaModels rows).
    xl(k, lo) = k > lo ? x[k-1] : 0
    xr(k, hi) = k < hi ? x[k+1] : 0
    JuMP.@objective(m, Min,
        sum(LV.lv25_potra_rheinboldt_bvp_u(x[k], xl(k, 1), xr(k, M), x[k+M], h) for k in 1:M) +
        sum(LV.lv25_potra_rheinboldt_bvp_v(x[k], xl(k, M + 1), xr(k, N), x[k-M], h) for k in M+1:N))
    return m
end
