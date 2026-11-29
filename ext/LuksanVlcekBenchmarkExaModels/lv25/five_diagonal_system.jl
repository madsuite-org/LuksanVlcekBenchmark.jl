@inline function LV.lv25_five_diagonal_system_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_five_diagonal_system_round, N0)
    EM.@add_var(c, x, N; start = -2)
    EM.@add_obj(c, LV.lv25_five_diagonal_system_first(x))
    EM.@add_obj(c, LV.lv25_five_diagonal_system_second(x))
    EM.@add_obj(c, LV.lv25_five_diagonal_system_middle(x, k) for k = 3:N-2)
    EM.@add_obj(c, LV.lv25_five_diagonal_system_penultimate(x, n) for n in N:N)
    EM.@add_obj(c, LV.lv25_five_diagonal_system_last(x, n) for n in N:N)
    return c
end

@inline LV.lv25_five_diagonal_system_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_five_diagonal_system_size(N),)

@inline LV.lv25_five_diagonal_system_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_five_diagonal_system_recipe(b; kwargs...), LV.lv25_five_diagonal_system_args(b, N)...; prod = prod)
