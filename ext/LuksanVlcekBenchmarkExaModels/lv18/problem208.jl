@inline function LV.lv18_problem208_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem208_round, N0)
    EM.@add_var(c, x, N; start = -one(T))
    con = EM.@add_con(c, LV.lv18_problem208_center(x, k) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, -3) for k in 4:N)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, -2) for k in 3:N)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, -1) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, 1) for k in 1:N-1)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, 2) for k in 1:N-2)
    EM.@add_con!(c, con, k => LV.lv18_problem208_neighbour(x, k, 3) for k in 1:N-3)
    return c
end

@inline LV.lv18_problem208_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem208_size(N),)

@inline LV.lv18_problem208_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem208_recipe(b; kwargs...), LV.lv18_problem208_args(b, N)...; prod = prod)
