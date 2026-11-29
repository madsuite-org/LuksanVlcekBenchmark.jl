@inline function LV.lv18_p44_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_p44_round, N0)
    M = EM.ArgNode1(LV.lv18_p44_side, N)
    h2 = one(T) / (M + 1)^2
    EM.@add_var(c, x, N; start = one(T))
    con = EM.@add_con(c, LV.lv18_p44_center(x, i, j, M, h2) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_west(x, i, j, M) for i in 2:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_east(x, i, j, M) for i in 1:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_south(x, i, j, M) for i in 1:M, j in 2:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_north(x, i, j, M) for i in 1:M, j in 1:M-1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_first(j, M) for i in 1:1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_last(j, M) for i in M:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_first(i, M) for i in 1:M, j in 1:1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_p44_last(i, M) for i in 1:M, j in M:M)
    return c
end

@inline LV.lv18_p44_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_p44_size(N),)

@inline LV.lv18_p44_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_p44_recipe(b; kwargs...), LV.lv18_p44_args(b, N)...; prod = prod)
