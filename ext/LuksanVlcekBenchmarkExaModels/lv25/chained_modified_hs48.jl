@inline function LV.lv25_chained_modified_hs48_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_chained_modified_hs48_round, N0)
    EM.@add_var(c, x, N; start = -1)
    EM.@add_obj(c, LV.lv25_chained_modified_hs48_objective(x, 3i - 2) for i = 1:(N-5)÷3+1)
    return c
end

@inline LV.lv25_chained_modified_hs48_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_chained_modified_hs48_size(N),)

@inline LV.lv25_chained_modified_hs48_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_chained_modified_hs48_recipe(b; kwargs...), LV.lv25_chained_modified_hs48_args(b, N)...; prod = prod)
