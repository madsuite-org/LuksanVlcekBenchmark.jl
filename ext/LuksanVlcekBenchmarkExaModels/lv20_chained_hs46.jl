@inline function LV.lv20_chained_hs46_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_chained_hs46_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv20_chained_hs46_start, 1:N))
    EM.@add_con(c, LV.lv20_chained_hs46_constraint1(x, l) for l in EM.ArgNode1(LV.lv20_chained_hs46_l2, N))
    EM.@add_con(c, LV.lv20_chained_hs46_constraint2(x, l) for l in EM.ArgNode1(LV.lv20_chained_hs46_l1, N))
    EM.@add_obj(c, LV.lv20_chained_hs46_objective(x, i) for i in 1:floor(Int, (N-2)/3))
    return c
end

@inline LV.lv20_chained_hs46_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_chained_hs46_size(N),)

@inline LV.lv20_chained_hs46_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_chained_hs46_recipe(b; kwargs...), LV.lv20_chained_hs46_args(b, N)...; prod = prod)
