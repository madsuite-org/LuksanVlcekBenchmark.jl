@inline function LV.lv20_trigonometric_tridiagonal_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_trigonometric_tridiagonal_round, N0)
    EM.@add_var(c, x, N; start = 1)
    EM.@add_con(c, LV.lv20_trigonometric_tridiagonal_constraint1(x))
    EM.@add_con(c, LV.lv20_trigonometric_tridiagonal_constraint2(x))
    EM.@add_con(c, LV.lv20_trigonometric_tridiagonal_constraint3(x, n) for n in N:N)
    EM.@add_con(c, LV.lv20_trigonometric_tridiagonal_constraint4(x, n) for n in N:N)
    EM.@add_obj(c, LV.lv20_trigonometric_tridiagonal_objective(x, i) for i = 2:N-1)
    EM.@add_obj(c, LV.lv20_trigonometric_tridiagonal_objective_first(x))
    EM.@add_obj(c, LV.lv20_trigonometric_tridiagonal_objective_last(x, n) for n in N:N)
    return c
end

@inline LV.lv20_trigonometric_tridiagonal_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_trigonometric_tridiagonal_size(N),)

@inline LV.lv20_trigonometric_tridiagonal_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_trigonometric_tridiagonal_recipe(b; kwargs...), LV.lv20_trigonometric_tridiagonal_args(b, N)...; prod = prod)
