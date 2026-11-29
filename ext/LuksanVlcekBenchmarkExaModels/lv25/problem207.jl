@inline function LV.lv25_problem207_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_problem207_round, N0)
    EM.@add_var(c, x, N; start = -1.0)
    # 1:1÷N is {1} only for N = 1; 1:1-1÷N and N+1÷N:N are empty only then.
    EM.@add_obj(c, LV.lv25_problem207_single(x) for k = 1:1÷N)
    EM.@add_obj(c, LV.lv25_problem207_first(x) for k = 1:1-1÷N)
    EM.@add_obj(c, LV.lv25_problem207_mid(x, k) for k = 2:N-1)
    EM.@add_obj(c, LV.lv25_problem207_last(x, n) for n in N+1÷N:N)
    return c
end

@inline LV.lv25_problem207_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_problem207_size(N),)

@inline LV.lv25_problem207_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_problem207_recipe(b; kwargs...), LV.lv25_problem207_args(b, N)...; prod = prod)
