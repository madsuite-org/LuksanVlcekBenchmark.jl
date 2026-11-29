@inline function LV.lv25_seven_diagonal_broyden_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_seven_diagonal_broyden_round, N0)
    p = T(LV.lv25_seven_diagonal_broyden_p)
    K = N ÷ 2
    EM.@add_var(c, x, N; start = -1.0)
    EM.@add_obj(c, LV.lv25_seven_diagonal_broyden_objective1(x, j, false, true, p) for j = 1:1)
    EM.@add_obj(c, LV.lv25_seven_diagonal_broyden_objective1(x, j, true, true, p) for j = 2:N-1)
    EM.@add_obj(c, LV.lv25_seven_diagonal_broyden_objective1(x, j, true, false, p) for j = N:N)
    EM.@add_obj(c, LV.lv25_seven_diagonal_broyden_objective2(x, j, K, p) for j = 1:K)
    return c
end

@inline LV.lv25_seven_diagonal_broyden_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_seven_diagonal_broyden_size(N),)

@inline LV.lv25_seven_diagonal_broyden_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_seven_diagonal_broyden_recipe(b; kwargs...), LV.lv25_seven_diagonal_broyden_args(b, N)...; prod = prod)
