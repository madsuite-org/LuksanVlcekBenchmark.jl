@inline function LV.lv25_driven_cavity_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_driven_cavity_round, N0)
    m = EM.ArgNode1(LV.lv25_driven_cavity_side, N)
    p = T(LV.lv25_driven_cavity_par)
    h = one(T) / (2 * (m + 2))
    EM.@add_var(c, x, N; start = 0.0)
    EM.@add_obj(c, LV.lv25_driven_cavity_obj(x, m, q[1], q[2], p, h, q[3], q[4], q[5], q[6], q[7], q[8], q[9], q[10]) for q in EM.ArgNode1(LV.lv25_driven_cavity_points, N))
    return c
end

@inline LV.lv25_driven_cavity_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_driven_cavity_size(N),)

@inline LV.lv25_driven_cavity_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_driven_cavity_recipe(b; kwargs...), LV.lv25_driven_cavity_args(b, N)...; prod = prod)
