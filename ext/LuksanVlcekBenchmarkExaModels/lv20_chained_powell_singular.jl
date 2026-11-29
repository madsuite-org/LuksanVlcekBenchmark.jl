@inline function LV.lv20_chained_powell_singular_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_chained_powell_singular_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv20_chained_powell_singular_start, 1:N))
    EM.@add_con(c, LV.lv20_chained_powell_singular_constraint1(x))
    # One row, but it indexes the last variable — so the index arrives as data
    # from a one-element set rather than as a number the structure has to know.
    EM.@add_con(c, LV.lv20_chained_powell_singular_constraint2(x, n) for n in N:N)
    EM.@add_obj(c, LV.lv20_chained_powell_singular_objective(x, i) for i = 1:N÷2-1)
    return c
end

@inline LV.lv20_chained_powell_singular_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_chained_powell_singular_size(N),)

@inline LV.lv20_chained_powell_singular_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_chained_powell_singular_recipe(b; kwargs...), LV.lv20_chained_powell_singular_args(b, N)...; prod = prod)
