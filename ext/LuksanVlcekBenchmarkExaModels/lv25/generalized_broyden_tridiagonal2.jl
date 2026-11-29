@inline function LV.lv25_generalized_broyden_tridiagonal2_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_generalized_broyden_tridiagonal2_round, N0)
    EM.@add_var(c, x, N; start = -1.0)
    EM.@add_obj(c, LV.lv25_generalized_broyden_tridiagonal2_objective(x, j, false, true) for j = 1:1)
    EM.@add_obj(c, LV.lv25_generalized_broyden_tridiagonal2_objective(x, j, true, true) for j = 2:N-1)
    EM.@add_obj(c, LV.lv25_generalized_broyden_tridiagonal2_objective(x, j, true, false) for j = N:N)
    return c
end

@inline LV.lv25_generalized_broyden_tridiagonal2_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_generalized_broyden_tridiagonal2_size(N),)

@inline LV.lv25_generalized_broyden_tridiagonal2_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_generalized_broyden_tridiagonal2_recipe(b; kwargs...), LV.lv25_generalized_broyden_tridiagonal2_args(b, N)...; prod = prod)
