@inline function LV.lv18_ascher_russel_bvp_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_ascher_russel_bvp_round, N0)
    h = one(T) / (N + 1)
    t = 2 * h^2
    EM.@add_var(c, x, N; start = one(T))
    EM.@add_con(c, LV.lv18_ascher_russel_bvp_first(x, h, t) + 0 * k for k in 1:1)
    EM.@add_con(c, LV.lv18_ascher_russel_bvp_middle(x, k, h, t) for k in 2:N-1)
    EM.@add_con(c, LV.lv18_ascher_russel_bvp_last(x, n, h, t) for n in N:N)
    return c
end

@inline LV.lv18_ascher_russel_bvp_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_ascher_russel_bvp_size(N),)

@inline LV.lv18_ascher_russel_bvp_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_ascher_russel_bvp_recipe(b; kwargs...), LV.lv18_ascher_russel_bvp_args(b, N)...; prod = prod)
