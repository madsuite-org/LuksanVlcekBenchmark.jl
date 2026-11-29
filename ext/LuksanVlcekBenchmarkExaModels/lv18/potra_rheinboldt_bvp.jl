@inline function LV.lv18_potra_rheinboldt_bvp_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_potra_rheinboldt_bvp_round, N0)
    n1 = N ÷ 2
    h = one(T) / (n1 + 1)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_potra_rheinboldt_bvp_x0, N))
    con = EM.@add_con(c, LV.lv18_potra_rheinboldt_bvp_center(x, k) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_first(x, k, n1, h) for k in 1:n1)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_second(x, k, n1, h) for k in n1+1:N)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_west(x, k) for k in 2:n1)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_east(x, k) for k in 1:n1-1)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_west(x, k) for k in n1+2:N)
    EM.@add_con!(c, con, k => LV.lv18_potra_rheinboldt_bvp_east(x, k) for k in n1+1:N-1)
    return c
end

@inline LV.lv18_potra_rheinboldt_bvp_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_potra_rheinboldt_bvp_size(N),)

@inline LV.lv18_potra_rheinboldt_bvp_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_potra_rheinboldt_bvp_recipe(b; kwargs...), LV.lv18_potra_rheinboldt_bvp_args(b, N)...; prod = prod)
