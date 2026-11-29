@inline function LV.lv18_problem214_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_problem214_round, N0)
    EM.@add_var(c, x, N; start = -one(T))
    con = EM.@add_con(c, LV.lv18_problem214_center(x, k) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, -5) for k in 6:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, -4) for k in 5:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, -3) for k in 4:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, -2) for k in 3:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, -1) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_problem214_neighbour(x, k, 1) for k in 1:N-1)
    return c
end

@inline LV.lv18_problem214_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_problem214_size(N),)

@inline LV.lv18_problem214_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_problem214_recipe(b; kwargs...), LV.lv18_problem214_args(b, N)...; prod = prod)
