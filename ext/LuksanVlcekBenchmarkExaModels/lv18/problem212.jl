@inline function LV.lv18_problem212_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem212_round, N0)
    EM.@add_var(c, x, N; start = T(0.5))
    EM.@add_con(c, LV.lv18_problem212_first(x) + 0 * k for k in 1:1)
    EM.@add_con(c, LV.lv18_problem212_other(x, k) for k in 2:N)
    return c
end

@inline LV.lv18_problem212_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem212_size(N),)

@inline LV.lv18_problem212_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem212_recipe(b; kwargs...), LV.lv18_problem212_args(b, N)...; prod = prod)
