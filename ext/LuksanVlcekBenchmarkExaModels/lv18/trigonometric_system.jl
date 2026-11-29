@inline function LV.lv18_trigonometric_system_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_trigonometric_system_round, N0)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_trigonometric_system_start_values, N))
    for r in 1:5
        EM.@add_con(c, LV.lv18_trigonometric_system_equation(x, j, r) for j = 1:N÷5)
    end
    return c
end

@inline LV.lv18_trigonometric_system_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_trigonometric_system_size(N),)

@inline LV.lv18_trigonometric_system_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_trigonometric_system_recipe(b; kwargs...), LV.lv18_trigonometric_system_args(b, N)...; prod = prod)
