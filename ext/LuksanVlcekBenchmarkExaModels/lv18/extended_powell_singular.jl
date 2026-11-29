@inline function LV.lv18_extended_powell_singular_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_extended_powell_singular_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv18_extended_powell_singular_start, 1:N))
    EM.@add_con(c, LV.lv18_extended_powell_singular_eq1(x, 4i - 3) for i = 1:N÷4)
    EM.@add_con(c, LV.lv18_extended_powell_singular_eq2(x, 4i - 2) for i = 1:N÷4)
    EM.@add_con(c, LV.lv18_extended_powell_singular_eq3(x, 4i - 1) for i = 1:N÷4)
    EM.@add_con(c, LV.lv18_extended_powell_singular_eq4(x, 4i) for i = 1:N÷4)
    return c
end

@inline LV.lv18_extended_powell_singular_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_extended_powell_singular_size(N),)

@inline LV.lv18_extended_powell_singular_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_extended_powell_singular_recipe(b; kwargs...), LV.lv18_extended_powell_singular_args(b, N)...; prod = prod)
