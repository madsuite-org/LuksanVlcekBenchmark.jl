@inline function LV.lv25_generalized_broyden_banded_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_generalized_broyden_banded_round, N0)
    p = T(LV.lv25_generalized_broyden_banded_p)
    EM.@add_var(c, x, N; start = -1.0)
    # Rows 1-5 have fewer than five lower neighbours; row N has no upper one.
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 0, 1, p) for j = 1:1)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 1, 1, p) for j = 2:2)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 2, 1, p) for j = 3:3)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 3, 1, p) for j = 4:4)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 4, 1, p) for j = 5:5)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 5, 1, p) for j = 6:N-1)
    EM.@add_obj(c, LV.lv25_generalized_broyden_banded_objective(x, j, 5, 0, p) for j = N:N)
    return c
end

@inline LV.lv25_generalized_broyden_banded_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_generalized_broyden_banded_size(N),)

@inline LV.lv25_generalized_broyden_banded_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_generalized_broyden_banded_recipe(b; kwargs...), LV.lv25_generalized_broyden_banded_args(b, N)...; prod = prod)
