@inline function LV.lv18_extended_powell_badly_scaled_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_extended_powell_badly_scaled_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv18_extended_powell_badly_scaled_start, 1:N))
    EM.@add_con(c, LV.lv18_extended_powell_badly_scaled_odd(x, 2i - 1) for i = 1:N÷2)
    EM.@add_con(c, LV.lv18_extended_powell_badly_scaled_even(x, 2i) for i = 1:N÷2)
    return c
end

@inline LV.lv18_extended_powell_badly_scaled_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_extended_powell_badly_scaled_size(N),)

@inline LV.lv18_extended_powell_badly_scaled_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_extended_powell_badly_scaled_recipe(b; kwargs...), LV.lv18_extended_powell_badly_scaled_args(b, N)...; prod = prod)
