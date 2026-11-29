@inline function LV.lv18_swirling_flow_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_swirling_flow_round, N0)
    M = N ÷ 2
    p = T(LV.lv18_swirling_flow_p)
    h = one(T) / (M + 1)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_swirling_flow_start_values, N))
    # Every row reads the g block, so each is paired with M.
    EM.@add_con(c, LV.lv18_swirling_flow_f1(x, m, p, h) for m in M:M)
    EM.@add_con(c, LV.lv18_swirling_flow_f2(x, m, p, h) for m in M:M)
    EM.@add_con(c, LV.lv18_swirling_flow_fmiddle(x, k, m, p, h) for (k, m) in Iterators.product(3:M-2, M:M))
    EM.@add_con(c, LV.lv18_swirling_flow_fpenultimate(x, m, p, h) for m in M:M)
    EM.@add_con(c, LV.lv18_swirling_flow_flast(x, m, p, h) for m in M:M)
    EM.@add_con(c, LV.lv18_swirling_flow_g1(x, m, p, h) for m in M:M)
    EM.@add_con(c, LV.lv18_swirling_flow_gmiddle(x, j, m, p, h) for (j, m) in Iterators.product(2:M-1, M:M))
    EM.@add_con(c, LV.lv18_swirling_flow_glast(x, m, p, h) for m in M:M)
    return c
end

@inline LV.lv18_swirling_flow_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_swirling_flow_size(N),)

@inline LV.lv18_swirling_flow_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_swirling_flow_recipe(b; kwargs...), LV.lv18_swirling_flow_args(b, N)...; prod = prod)
