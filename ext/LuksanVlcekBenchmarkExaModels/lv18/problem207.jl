@inline function LV.lv18_problem207_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem207_round, N0)
    EM.@add_var(c, x, N; start = -one(T))
    con = EM.@add_con(c, LV.lv18_problem207_center(x, k) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_problem207_west(x, k) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_problem207_east(x, k) for k in 1:N-1)
    return c
end

@inline LV.lv18_problem207_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem207_size(N),)

@inline LV.lv18_problem207_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem207_recipe(b; kwargs...), LV.lv18_problem207_args(b, N)...; prod = prod)
