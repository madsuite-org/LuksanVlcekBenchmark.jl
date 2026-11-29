@inline function LV.lv25_nonlinear_biharmonic_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    m = EM.ArgNode1(LV.lv25_nonlinear_biharmonic_side, N)
    p = 500 * one(T) / (m + 2)^4
    EM.@add_var(c, x, N; start = 0.0)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 0, 1, 1, 0, 0, 1, 1) for i = 1:1, j = 1:1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 1, 1, 1, 0, 0, 1, 1) for i = 2:2, j = 1:1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 1, 0, 0, 1, 1) for i = 3:m-2, j = 1:1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 0, 0, 0, 1, 1) for i = m-1:m-1, j = 1:1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 0, 0, 0, 0, 1, 1) for i = m:m, j = 1:1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 0, 1, 1, 0, 1, 1, 1) for i = 1:1, j = 2:2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 1, 1, 1, 0, 1, 1, 1) for i = 2:2, j = 2:2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 1, 0, 1, 1, 1) for i = 3:m-2, j = 2:2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 0, 0, 1, 1, 1) for i = m-1:m-1, j = 2:2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 0, 0, 0, 1, 1, 1) for i = m:m, j = 2:2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 0, 1, 1, 1, 1, 1, 1) for i = 1:1, j = 3:m-2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 1, 1, 1, 1, 1, 1, 1) for i = 2:2, j = 3:m-2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 1, 1, 1, 1, 1) for i = 3:m-2, j = 3:m-2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 0, 1, 1, 1, 1) for i = m-1:m-1, j = 3:m-2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 0, 0, 1, 1, 1, 1) for i = m:m, j = 3:m-2)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 0, 1, 1, 1, 1, 1, 0) for i = 1:1, j = m-1:m-1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 1, 1, 1, 1, 1, 1, 0) for i = 2:2, j = m-1:m-1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 1, 1, 1, 1, 0) for i = 3:m-2, j = m-1:m-1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 0, 1, 1, 1, 0) for i = m-1:m-1, j = m-1:m-1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 0, 0, 1, 1, 1, 0) for i = m:m, j = m-1:m-1)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 0, 1, 1, 1, 1, 0, 0) for i = 1:1, j = m:m)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 0, 1, 1, 1, 1, 1, 0, 0) for i = 2:2, j = m:m)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 1, 1, 1, 0, 0) for i = 3:m-2, j = m:m)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 1, 0, 1, 1, 0, 0) for i = m-1:m-1, j = m:m)
    EM.@add_obj(c, LV.lv25_nonlinear_biharmonic_obj(x, m, i, j, p, 1, 1, 0, 0, 1, 1, 0, 0) for i = m:m, j = m:m)
    return c
end

@inline LV.lv25_nonlinear_biharmonic_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_nonlinear_biharmonic_size(N),)

@inline LV.lv25_nonlinear_biharmonic_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_nonlinear_biharmonic_recipe(b; kwargs...), LV.lv25_nonlinear_biharmonic_args(b, N)...; prod = prod)
