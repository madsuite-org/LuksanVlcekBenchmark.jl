@inline function LV.lv25_ascher_russel_bvp_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_ascher_russel_bvp_round, N0)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = 1.0)
    EM.@add_obj(c, LV.lv25_ascher_russel_bvp_first(x, h))
    EM.@add_obj(c, LV.lv25_ascher_russel_bvp_mid(x, h, k) for k = 2:N-1)
    EM.@add_obj(c, LV.lv25_ascher_russel_bvp_last(x, h, n) for n in N:N)
    return c
end

@inline LV.lv25_ascher_russel_bvp_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_ascher_russel_bvp_size(N),)

@inline LV.lv25_ascher_russel_bvp_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_ascher_russel_bvp_recipe(b; kwargs...), LV.lv25_ascher_russel_bvp_args(b, N)...; prod = prod)
