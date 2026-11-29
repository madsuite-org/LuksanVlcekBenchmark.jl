function LV.lv25_allgower_georg_bvp_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_allgower_georg_bvp_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = 1.0)
    a = LV.lv25_allgower_georg_bvp_a
    b = LV.lv25_allgower_georg_bvp_b
    h2 = ((b - a) / (N + 1))^2
    if N == 1
        JuMP.@objective(m, Min, LV.lv25_allgower_georg_bvp_single(x, h2, N + 1, 0.3, 1))
    else
        ks = LV.lv25_allgower_georg_bvp_split(N)
        cl = LV.lv25_allgower_georg_bvp_clast(N)
        JuMP.@objective(m, Min, LV.lv25_allgower_georg_bvp_first(x, h2, N + 1, 0.3, 1) +
            sum(LV.lv25_allgower_georg_bvp_mid(x, h2, N + 1, 0.3, k) for k in 2:ks; init = 0) +
            sum(LV.lv25_allgower_georg_bvp_mid(x, h2, N + 1, -0.3, k) for k in ks+1:N-1; init = 0) +
            LV.lv25_allgower_georg_bvp_last(x, h2, N + 1, cl, N))
    end
    return m
end
