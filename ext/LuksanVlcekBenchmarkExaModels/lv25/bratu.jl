@inline function LV.lv25_bratu_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_bratu_round, N0)
    m = EM.ArgNode1(LV.lv25_bratu_side, N)
    p = EM.ArgNode1(LV.lv25_bratu_par, N)
    EM.@add_var(c, x, N; start = 1.0)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 0, 1, 0, 1) for i = 1:1, j = 1:1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 1, 0, 1) for i = 2:m-1, j = 1:1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 0, 0, 1) for i = m:m, j = 1:1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 0, 1, 1, 1) for i = 1:1, j = 2:m-1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 1, 1, 1) for i = 2:m-1, j = 2:m-1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 0, 1, 1) for i = m:m, j = 2:m-1)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 0, 1, 1, 0) for i = 1:1, j = m:m)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 1, 1, 0) for i = 2:m-1, j = m:m)
    EM.@add_obj(c, LV.lv25_bratu_obj(x, m, i, j, p, 1, 0, 1, 0) for i = m:m, j = m:m)
    return c
end

@inline LV.lv25_bratu_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_bratu_size(N),)

@inline LV.lv25_bratu_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_bratu_recipe(b; kwargs...), LV.lv25_bratu_args(b, N)...; prod = prod)
