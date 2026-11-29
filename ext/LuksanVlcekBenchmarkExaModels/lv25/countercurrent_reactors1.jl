@inline function LV.lv25_countercurrent_reactors1_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_countercurrent_reactors1_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_countercurrent_reactors1_start, 1:N))
    a = T(LV.lv25_countercurrent_reactors1_a)
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_first(x, a))
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_second(x, a))
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_odd(x, a, 2i + 1) for i = 1:(N-4)÷2)
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_even(x, a, 2i + 2) for i = 1:(N-4)÷2)
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_penultimate(x, a, n) for n in N:N)
    EM.@add_obj(c, LV.lv25_countercurrent_reactors1_last(x, a, n) for n in N:N)
    return c
end

@inline LV.lv25_countercurrent_reactors1_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_countercurrent_reactors1_size(N),)

@inline LV.lv25_countercurrent_reactors1_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_countercurrent_reactors1_recipe(b; kwargs...), LV.lv25_countercurrent_reactors1_args(b, N)...; prod = prod)
