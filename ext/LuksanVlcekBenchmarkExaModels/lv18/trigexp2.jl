@inline function LV.lv18_trigexp2_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_trigexp2_round, N0)
    EM.@add_var(c, x, N; start = 1)
    EM.@add_con(c, LV.lv18_trigexp2_first(x))
    EM.@add_con(c, LV.lv18_trigexp2_odd(x, 2i + 1) for i = 1:(N-3)÷2)
    EM.@add_con(c, LV.lv18_trigexp2_last(x, n) for n in N:N)
    EM.@add_con(c, LV.lv18_trigexp2_even(x, 2i) for i = 1:(N-1)÷2)
    return c
end

@inline LV.lv18_trigexp2_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_trigexp2_size(N),)

@inline LV.lv18_trigexp2_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_trigexp2_recipe(b; kwargs...), LV.lv18_trigexp2_args(b, N)...; prod = prod)
