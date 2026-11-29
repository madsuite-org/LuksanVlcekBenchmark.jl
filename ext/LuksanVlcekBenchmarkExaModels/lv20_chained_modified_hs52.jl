@inline function LV.lv20_chained_modified_hs52_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_chained_modified_hs52_round, N0)
    EM.@add_var(c, x, N; start = LV.lv20_chained_modified_hs52_start(1))
    EM.@add_con(c, LV.lv20_chained_modified_hs52_constraint1(x, l) for l in EM.ArgNode1(LV.lv20_chained_modified_hs52_l1, N))
    EM.@add_con(c, LV.lv20_chained_modified_hs52_constraint2(x, l) for l in EM.ArgNode1(LV.lv20_chained_modified_hs52_l2, N))
    EM.@add_con(c, LV.lv20_chained_modified_hs52_constraint3(x, l) for l in EM.ArgNode1(LV.lv20_chained_modified_hs52_l3, N))
    EM.@add_obj(c, LV.lv20_chained_modified_hs52_objective(x, i) for i in 1:floor(Int, (N-1)/4))
    return c
end

@inline LV.lv20_chained_modified_hs52_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_chained_modified_hs52_size(N),)

@inline LV.lv20_chained_modified_hs52_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_chained_modified_hs52_recipe(b; kwargs...), LV.lv20_chained_modified_hs52_args(b, N)...; prod = prod)
