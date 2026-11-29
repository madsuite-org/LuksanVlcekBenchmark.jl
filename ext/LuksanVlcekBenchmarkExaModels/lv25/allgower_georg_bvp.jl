@inline function LV.lv25_allgower_georg_bvp_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_allgower_georg_bvp_round, N0)
    a = T(LV.lv25_allgower_georg_bvp_a)
    b = T(LV.lv25_allgower_georg_bvp_b)
    h2 = ((b - a) / (N + 1))^2
    n1 = N + 1
    ca = T(0.3)
    ks = EM.ArgNode1(LV.lv25_allgower_georg_bvp_split, N)
    cl = EM.ArgNode1(LV.lv25_allgower_georg_bvp_clast, N)
    EM.@add_var(c, x, N; start = 1.0)
    # 1:1÷N is {1} only for N = 1; 1:1-1÷N and N+1÷N:N are empty only then.
    EM.@add_obj(c, LV.lv25_allgower_georg_bvp_single(x, h2, n1, ca, k) for k = 1:1÷N)
    EM.@add_obj(c, LV.lv25_allgower_georg_bvp_first(x, h2, n1, ca, k) for k = 1:1-1÷N)
    EM.@add_obj(c, LV.lv25_allgower_georg_bvp_mid(x, h2, n1, ca, k) for k = 2:ks)
    EM.@add_obj(c, LV.lv25_allgower_georg_bvp_mid(x, h2, n1, -ca, k) for k = ks+1:N-1)
    EM.@add_obj(c, LV.lv25_allgower_georg_bvp_last(x, h2, n1, cl, n) for n in N+1÷N:N)
    return c
end

@inline LV.lv25_allgower_georg_bvp_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_allgower_georg_bvp_size(N),)

@inline LV.lv25_allgower_georg_bvp_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_allgower_georg_bvp_recipe(b; kwargs...), LV.lv25_allgower_georg_bvp_args(b, N)...; prod = prod)
