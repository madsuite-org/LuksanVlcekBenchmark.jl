@inline function LV.lv18_problem202_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem202_round, N0)
    EM.@add_var(c, x, N; start = T(2))
    EM.@add_con(c, LV.lv18_problem202_main(x, k) for k in 1:N-1)
    EM.@add_con(c, LV.lv18_problem202_last(x, n) for n in N:N)
    return c
end

@inline LV.lv18_problem202_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem202_size(N),)

@inline LV.lv18_problem202_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem202_recipe(b; kwargs...), LV.lv18_problem202_args(b, N)...; prod = prod)
