@inline function LV.lv18_bratu_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_bratu_round, N0)
    M = EM.ArgNode1(LV.lv18_bratu_side, N)
    par = T(6.7) / (M + 1)^2
    EM.@add_var(c, x, N; start = zero(T))
    con = EM.@add_con(c, LV.lv18_bratu_center(x, i, j, M, par) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_bratu_west(x, i, j, M) for i in 2:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_bratu_east(x, i, j, M) for i in 1:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_bratu_south(x, i, j, M) for i in 1:M, j in 2:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_bratu_north(x, i, j, M) for i in 1:M, j in 1:M-1)
    return c
end

@inline LV.lv18_bratu_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_bratu_size(N),)

@inline LV.lv18_bratu_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_bratu_recipe(b; kwargs...), LV.lv18_bratu_args(b, N)...; prod = prod)
