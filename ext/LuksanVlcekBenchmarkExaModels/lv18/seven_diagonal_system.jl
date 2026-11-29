@inline function LV.lv18_seven_diagonal_system_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_seven_diagonal_system_round, N0)
    EM.@add_var(c, x, N; start = -3)
    EM.@add_con(c, LV.lv18_seven_diagonal_system_first(x))
    EM.@add_con(c, LV.lv18_seven_diagonal_system_second(x))
    EM.@add_con(c, LV.lv18_seven_diagonal_system_third(x))
    EM.@add_con(c, LV.lv18_seven_diagonal_system_middle(x, k) for k = 4:N-3)
    EM.@add_con(c, LV.lv18_seven_diagonal_system_antepenultimate(x, n) for n in N:N)
    EM.@add_con(c, LV.lv18_seven_diagonal_system_penultimate(x, n) for n in N:N)
    EM.@add_con(c, LV.lv18_seven_diagonal_system_last(x, n) for n in N:N)
    return c
end

@inline LV.lv18_seven_diagonal_system_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_seven_diagonal_system_size(N),)

@inline LV.lv18_seven_diagonal_system_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_seven_diagonal_system_recipe(b; kwargs...), LV.lv18_seven_diagonal_system_args(b, N)...; prod = prod)
