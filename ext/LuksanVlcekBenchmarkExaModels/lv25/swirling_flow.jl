@inline function LV.lv25_swirling_flow_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_swirling_flow_round, N0)
    M = N ÷ 2
    p = T(LV.lv25_swirling_flow_par)
    h = one(T) / (M + 1)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_swirling_flow_start, Iterators.product(1:N, N:N)))
    # f rows: k = 1, 2, 3:M-2, M-1, M.
    EM.@add_obj(c, LV.lv25_swirling_flow_f(x[k], 0, 0, x[k+1], x[k+2], x[M+k], 0, x[M+k+1], 1, p, h) for k = 1:1)
    EM.@add_obj(c, LV.lv25_swirling_flow_f(x[k], 0, x[k-1], x[k+1], x[k+2], x[M+k], x[M+k-1], x[M+k+1], 0, p, h) for k = 2:2)
    EM.@add_obj(c, LV.lv25_swirling_flow_f(x[k], x[k-2], x[k-1], x[k+1], x[k+2], x[M+k], x[M+k-1], x[M+k+1], 0, p, h) for k = 3:M-2)
    EM.@add_obj(c, LV.lv25_swirling_flow_f(x[k], x[k-2], x[k-1], x[k+1], 0, x[M+k], x[M+k-1], x[M+k+1], 0, p, h) for k = M-1:M-1)
    EM.@add_obj(c, LV.lv25_swirling_flow_f(x[k], x[k-2], x[k-1], 0, 0, x[M+k], x[M+k-1], 0, 1, p, h) for k = M:M)
    # g rows: j = 1, 2:M-1, M (variable M+j).
    EM.@add_obj(c, LV.lv25_swirling_flow_g(x[M+j], 0, x[M+j+1], x[j], 0, x[j+1], 1, p, h) for j = 1:1)
    EM.@add_obj(c, LV.lv25_swirling_flow_g(x[M+j], x[M+j-1], x[M+j+1], x[j], x[j-1], x[j+1], 0, p, h) for j = 2:M-1)
    EM.@add_obj(c, LV.lv25_swirling_flow_g(x[M+j], x[M+j-1], 0, x[j], x[j-1], 0, 1, p, h) for j = M:M)
    return c
end

@inline LV.lv25_swirling_flow_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_swirling_flow_size(N),)

@inline LV.lv25_swirling_flow_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_swirling_flow_recipe(b; kwargs...), LV.lv25_swirling_flow_args(b, N)...; prod = prod)
