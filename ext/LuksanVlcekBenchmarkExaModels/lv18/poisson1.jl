@inline function LV.lv18_poisson1_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_poisson1_round, N0)
    M = EM.ArgNode1(LV.lv18_poisson1_side, N)
    par = one(T) / (M + 1)^2
    EM.@add_var(c, x, N; start = -one(T))
    con = EM.@add_con(c, LV.lv18_poisson1_center(x, i, j, M, par) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_west(x, i, j, M) for i in 2:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_east(x, i, j, M) for i in 1:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_south(x, i, j, M) for i in 1:M, j in 2:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_north(x, i, j, M) for i in 1:M, j in 1:M-1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_low_boundary() + 0 * j for i in 1:1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_high_boundary(j, M) for i in M:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_low_boundary() + 0 * i for i in 1:M, j in 1:1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson1_high_boundary(i, M) for i in 1:M, j in M:M)
    return c
end

@inline LV.lv18_poisson1_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_poisson1_size(N),)

@inline LV.lv18_poisson1_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_poisson1_recipe(b; kwargs...), LV.lv18_poisson1_args(b, N)...; prod = prod)
