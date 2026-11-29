@inline function LV.lv18_p31_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_p31_round, N0)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_p31_x0, N))
    con = EM.@add_con(c, LV.lv18_p31_center(x, k, h) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_p31_west(x, k) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_p31_east(x, k) for k in 1:N-1)
    return c
end

@inline LV.lv18_p31_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_p31_size(N),)

@inline LV.lv18_p31_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_p31_recipe(b; kwargs...), LV.lv18_p31_args(b, N)...; prod = prod)
