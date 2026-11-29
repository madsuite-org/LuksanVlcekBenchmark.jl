@inline function LV.lv25_problem206_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_problem206_round, N0)
    h = one(T) / (N + 1)
    EM.@add_var(c, x, N; start = 1.0)
    # 1:1÷N is {1} only for N = 1; 1:1-1÷N and N+1÷N:N are empty only then.
    EM.@add_obj(c, LV.lv25_problem206_single(x, h) for k = 1:1÷N)
    EM.@add_obj(c, LV.lv25_problem206_first(x, h) for k = 1:1-1÷N)
    EM.@add_obj(c, LV.lv25_problem206_mid(x, h, k) for k = 2:N-1)
    EM.@add_obj(c, LV.lv25_problem206_last(x, h, n) for n in N+1÷N:N)
    return c
end

@inline LV.lv25_problem206_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_problem206_size(N),)

@inline LV.lv25_problem206_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_problem206_recipe(b; kwargs...), LV.lv25_problem206_args(b, N)...; prod = prod)
