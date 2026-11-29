@inline function LV.lv25_attracting_repelling_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_attracting_repelling_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_attracting_repelling_start, 1:N))
    EM.@add_obj(c, LV.lv25_attracting_repelling_first(x))
    EM.@add_obj(c, LV.lv25_attracting_repelling_even(x, i) for i = 1:N-1)
    EM.@add_obj(c, LV.lv25_attracting_repelling_odd(x, i) for i = 1:N-2)
    return c
end

@inline LV.lv25_attracting_repelling_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_attracting_repelling_size(N),)

@inline LV.lv25_attracting_repelling_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_attracting_repelling_recipe(b; kwargs...), LV.lv25_attracting_repelling_args(b, N)...; prod = prod)
