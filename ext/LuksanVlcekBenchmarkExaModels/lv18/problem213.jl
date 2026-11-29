@inline function LV.lv18_problem213_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem213_round, N0)
    s = (one(T) / (N + 1))^2
    EM.@add_var(c, x, N; start = one(T))
    con = EM.@add_con(c, LV.lv18_problem213_center(x, k, s) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_problem213_west(x, k) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_problem213_east(x, k) for k in 1:N-1)
    EM.@add_con!(c, con, n => LV.lv18_problem213_boundary(x, n) for n in N:N)
    return c
end

@inline LV.lv18_problem213_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem213_size(N),)

@inline LV.lv18_problem213_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem213_recipe(b; kwargs...), LV.lv18_problem213_args(b, N)...; prod = prod)
