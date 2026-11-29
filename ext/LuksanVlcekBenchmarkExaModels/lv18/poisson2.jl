@inline function LV.lv18_poisson2_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_poisson2_round, N0)
    M = EM.ArgNode1(LV.lv18_poisson2_side, N)
    par = one(T) / (M + 1)^2
    p = T(pi)
    EM.@add_var(c, x, N; start = zero(T))
    con = EM.@add_con(c, LV.lv18_poisson2_center(x, i, j, M, par, p) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_first(x, i + (j - 1) * M, 1, M, par, p) for i in 1:1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_middle(x, i + (j - 1) * M, 1, M, par, p) for i in 2:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_last(x, i + (j - 1) * M, 1, M, par, p) for i in M:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_first(x, i + (j - 1) * M, M, M, par, p) for i in 1:M, j in 1:1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_middle(x, i + (j - 1) * M, M, M, par, p) for i in 1:M, j in 2:M-1)
    EM.@add_con!(c, con, (i, j) => LV.lv18_poisson2_last(x, i + (j - 1) * M, M, M, par, p) for i in 1:M, j in M:M)
    return c
end

@inline LV.lv18_poisson2_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_poisson2_size(N),)

@inline LV.lv18_poisson2_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_poisson2_recipe(b; kwargs...), LV.lv18_poisson2_args(b, N)...; prod = prod)
