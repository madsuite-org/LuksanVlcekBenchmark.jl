@inline function LV.lv18_countercurrent_reactors2_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_countercurrent_reactors2_round, N0)
    a = T(LV.lv18_countercurrent_reactors2_a)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv18_countercurrent_reactors2_start, 1:N))
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_first(x, a))
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_second(x, a))
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_third(x, a))
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_middle(x, k) for k = 4:N-2)
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_penultimate(x, n) for n in N:N)
    EM.@add_con(c, LV.lv18_countercurrent_reactors2_last(x, n) for n in N:N)
    return c
end

@inline LV.lv18_countercurrent_reactors2_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_countercurrent_reactors2_size(N),)

@inline LV.lv18_countercurrent_reactors2_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_countercurrent_reactors2_recipe(b; kwargs...), LV.lv18_countercurrent_reactors2_args(b, N)...; prod = prod)
