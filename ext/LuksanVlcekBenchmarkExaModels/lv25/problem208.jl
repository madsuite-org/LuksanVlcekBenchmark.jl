@inline function LV.lv25_problem208_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_problem208_round, N0)
    EM.@add_var(c, x, N; start = -1.0)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], 0, 0, 0, x[k+1], x[k+2], x[k+3]) for k = 1:1)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], 0, 0, x[k-1], x[k+1], x[k+2], x[k+3]) for k = 2:2)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], 0, x[k-2], x[k-1], x[k+1], x[k+2], x[k+3]) for k = 3:3)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], x[k-3], x[k-2], x[k-1], x[k+1], x[k+2], x[k+3]) for k = 4:N-3)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], x[k-3], x[k-2], x[k-1], x[k+1], x[k+2], 0) for k = N-2:N-2)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], x[k-3], x[k-2], x[k-1], x[k+1], 0, 0) for k = N-1:N-1)
    EM.@add_obj(c, LV.lv25_problem208_obj(x[k], x[k-3], x[k-2], x[k-1], 0, 0, 0) for k = N:N)
    return c
end

@inline LV.lv25_problem208_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_problem208_size(N),)

@inline LV.lv25_problem208_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_problem208_recipe(b; kwargs...), LV.lv25_problem208_args(b, N)...; prod = prod)
