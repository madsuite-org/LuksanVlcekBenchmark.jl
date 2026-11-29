@inline function LV.lv18_p34_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_p34_round, N0)
    h2 = (one(T) / (N + 1))^2
    EM.@add_var(c, x, N; start = zero(T))
    con = EM.@add_con(c, LV.lv18_p34_center(x, k, h2) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_p34_west(x, k) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_p34_east(x, k) for k in 1:N-1)
    return c
end

@inline LV.lv18_p34_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_p34_size(N),)

@inline LV.lv18_p34_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_p34_recipe(b; kwargs...), LV.lv18_p34_args(b, N)...; prod = prod)
