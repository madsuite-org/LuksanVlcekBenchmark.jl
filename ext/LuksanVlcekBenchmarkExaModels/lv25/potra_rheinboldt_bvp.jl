@inline function LV.lv25_potra_rheinboldt_bvp_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_potra_rheinboldt_bvp_round, N0)
    M = N ÷ 2
    h = one(T) / (M + 1)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_potra_rheinboldt_bvp_start, Iterators.product(1:N, N:N)))
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_u(x[k], 0, x[k+1], x[k+M], h) for k = 1:1)
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_u(x[k], x[k-1], x[k+1], x[k+M], h) for k = 2:M-1)
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_u(x[k], x[k-1], 0, x[k+M], h) for k = M:M)
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_v(x[k], 0, x[k+1], x[k-M], h) for k = M+1:M+1)
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_v(x[k], x[k-1], x[k+1], x[k-M], h) for k = M+2:N-1)
    EM.@add_obj(c, LV.lv25_potra_rheinboldt_bvp_v(x[k], x[k-1], 0, x[k-M], h) for k = N:N)
    return c
end

@inline LV.lv25_potra_rheinboldt_bvp_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_potra_rheinboldt_bvp_size(N),)

@inline LV.lv25_potra_rheinboldt_bvp_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_potra_rheinboldt_bvp_recipe(b; kwargs...), LV.lv25_potra_rheinboldt_bvp_args(b, N)...; prod = prod)
