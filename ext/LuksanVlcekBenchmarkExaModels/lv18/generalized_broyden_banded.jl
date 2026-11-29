@inline function LV.lv18_generalized_broyden_banded_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_generalized_broyden_banded_round, N0)
    EM.@add_var(c, x, N; start = -1)
    # Rows 1-5 have a shorter band; each is a single row with a fixed index.
    for k in 1:5
        EM.@add_con(c, LV.lv18_generalized_broyden_banded_head(x, k))
    end
    EM.@add_con(c, LV.lv18_generalized_broyden_banded_middle(x, k) for k = 6:N-1)
    EM.@add_con(c, LV.lv18_generalized_broyden_banded_last(x, n) for n in N:N)
    return c
end

@inline LV.lv18_generalized_broyden_banded_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_generalized_broyden_banded_size(N),)

@inline LV.lv18_generalized_broyden_banded_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_generalized_broyden_banded_recipe(b; kwargs...), LV.lv18_generalized_broyden_banded_args(b, N)...; prod = prod)
