# One generator per pair of boundary classes (see src/lv18/driven_cavity.jl).
# `@add_con!` rebinds the core, so these return it.
@inline function _lv18_driven_cavity_block(c, con, x, M, h, q, ri, rj, vi, vj)
    EM.@add_con!(c, con, (i, j) => LV.lv18_driven_cavity_rest(x, i + (j - 1) * M, M, h, q, vi, vj) for i in ri, j in rj)
    return c
end
@inline function _lv18_driven_cavity_row(c, con, x, M, h, q, ri, vi, r)
    c = _lv18_driven_cavity_block(c, con, x, M, h, q, ri, r[1], vi, Val(1))
    c = _lv18_driven_cavity_block(c, con, x, M, h, q, ri, r[2], vi, Val(2))
    c = _lv18_driven_cavity_block(c, con, x, M, h, q, ri, r[3], vi, Val(3))
    c = _lv18_driven_cavity_block(c, con, x, M, h, q, ri, r[4], vi, Val(4))
    c = _lv18_driven_cavity_block(c, con, x, M, h, q, ri, r[5], vi, Val(5))
    return c
end

@inline function LV.lv18_driven_cavity_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_driven_cavity_round, N0)
    M = EM.ArgNode1(LV.lv18_driven_cavity_side, N)
    h = T(0.5) / (M + 2)
    q = T(LV.lv18_driven_cavity_par) / 4
    EM.@add_var(c, x, N; start = zero(T))
    con = EM.@add_con(c, LV.lv18_driven_cavity_center(x, i + (j - 1) * M) for i in 1:M, j in 1:M)
    r = (1:1, 2:2, 3:M-2, M-1:M-1, M:M)
    c = _lv18_driven_cavity_row(c, con, x, M, h, q, r[1], Val(1), r)
    c = _lv18_driven_cavity_row(c, con, x, M, h, q, r[2], Val(2), r)
    c = _lv18_driven_cavity_row(c, con, x, M, h, q, r[3], Val(3), r)
    c = _lv18_driven_cavity_row(c, con, x, M, h, q, r[4], Val(4), r)
    c = _lv18_driven_cavity_row(c, con, x, M, h, q, r[5], Val(5), r)
    return c
end

@inline LV.lv18_driven_cavity_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_driven_cavity_size(N),)

@inline LV.lv18_driven_cavity_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_driven_cavity_recipe(b; kwargs...), LV.lv18_driven_cavity_args(b, N)...; prod = prod)
