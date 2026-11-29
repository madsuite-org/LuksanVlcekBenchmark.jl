@inline function LV.lv18_nonlinear_biharmonic_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_nonlinear_biharmonic_round, N0)
    M = EM.ArgNode1(LV.lv18_nonlinear_biharmonic_side, N)
    par = T(500) / (M + 2)^4
    h = (M + 3) ÷ 2
    EM.@add_var(c, x, N; start = zero(T))
    con = EM.@add_con(c, LV.lv18_nonlinear_biharmonic_center(x, i + (j - 1) * M, par) for i in 1:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_nonlinear_biharmonic_load(x, i + (j - 1) * M, par) for i in 1:h-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => LV.lv18_nonlinear_biharmonic_load(x, i + (j - 1) * M, -par) for i in h:M, j in 1:M)
    # The stencil of `LV.lv18_nonlinear_biharmonic_stencil`, each term on the
    # rectangle of grid points that have that neighbour.
    t = LV.lv18_nonlinear_biharmonic_term
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -2M, 1) for i in 1:M, j in 3:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -M - 1, 2) for i in 2:M, j in 2:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -M, -8) for i in 1:M, j in 2:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -M + 1, 2) for i in 1:M-1, j in 2:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -2, 1) for i in 3:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, -1, -8) for i in 2:M, j in 1:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, 1, -8) for i in 1:M-1, j in 1:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, 2, 1) for i in 1:M-2, j in 1:M)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, M - 1, 2) for i in 2:M, j in 1:M-1)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, M, -8) for i in 1:M, j in 1:M-1)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, M + 1, 2) for i in 1:M-1, j in 1:M-1)
    EM.@add_con!(c, con, (i, j) => t(x, i + (j - 1) * M, 2M, 1) for i in 1:M, j in 1:M-2)
    return c
end

@inline LV.lv18_nonlinear_biharmonic_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_nonlinear_biharmonic_size(N),)

@inline LV.lv18_nonlinear_biharmonic_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_nonlinear_biharmonic_recipe(b; kwargs...), LV.lv18_nonlinear_biharmonic_args(b, N)...; prod = prod)
