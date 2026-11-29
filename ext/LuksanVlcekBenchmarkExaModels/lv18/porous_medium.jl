@inline function LV.lv18_porous_medium_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_porous_medium_round, N0)
    M = EM.ArgNode1(LV.lv18_porous_medium_side, N)
    par = T(50) / (M + 1)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_porous_medium_x0, N))
    con = EM.@add_con(c, LV.lv18_porous_medium_center(x, i + (j - 1) * M) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_ifirst(x, i + (j - 1) * M, par) for i in 1:1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_imiddle(x, i + (j - 1) * M, par) for i in 2:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_ilast(x, i + (j - 1) * M, par) for i in M:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_jfirst(x, i + (j - 1) * M, M) for i in 1:M, j in 1:1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_jmiddle(x, i + (j - 1) * M, M) for i in 1:M, j in 2:M-1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_jlast(x, i + (j - 1) * M, M) for i in 1:M, j in M:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_porous_medium_corner(x, i + (j - 1) * M, M, par) for i in 1:1, j in 1:1)
    return c
end

@inline LV.lv18_porous_medium_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_porous_medium_size(N),)

@inline LV.lv18_porous_medium_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_porous_medium_recipe(b; kwargs...), LV.lv18_porous_medium_args(b, N)...; prod = prod)
