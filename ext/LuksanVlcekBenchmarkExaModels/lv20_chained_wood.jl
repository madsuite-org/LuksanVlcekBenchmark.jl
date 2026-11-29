@inline function LV.lv20_chained_wood_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_chained_wood_round, N0)
    # Bind the unit scalar outside the generator: the closure then captures an
    # isbits value rather than Type{T}, which GPU broadcast kernels reject on
    # some targets.  `Fix2` keeps it a named type, so nothing anonymous reaches
    # the serialized core.
    o = T(1)
    EM.@add_var(c, x, N; start = Base.Generator(Base.Fix2(LV.lv20_chained_wood_start, o), 1:N))
    con = EM.@add_con(c, LV.lv20_chained_wood_constraint(x, k) for k in 1:N-7)
    EM.@add_con!(c, con, k => LV.lv20_chained_wood_constraint_aug(x, k) for k in 1:N-7)
    EM.@add_obj(c, LV.lv20_chained_wood_objective(x, i, T) for i = 1:N÷2-1)
    return c
end

@inline LV.lv20_chained_wood_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_chained_wood_size(N),)

@inline LV.lv20_chained_wood_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_chained_wood_recipe(b; kwargs...), LV.lv20_chained_wood_args(b, N)...; prod = prod)
