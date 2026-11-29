@inline function LV.lv25_sparse_nazareth_trigonometric_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_sparse_nazareth_trigonometric_round, N0)
    K = N ÷ 2
    # `(i, N)` pairs: the start depends on the size.
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_sparse_nazareth_trigonometric_start, Base.Iterators.product(1:N, N:N)))
    # Split by the band's ends (j ≤ 2, j ≥ N-1) and by the far index (j ≤ K or j > K).
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j + K, N, 0, 2) for j = 1:1)
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j + K, N, 1, 2) for j = 2:2)
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j + K, N, 2, 2) for j = 3:K)
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j - K, N, 2, 2) for j = K+1:N-2)
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j - K, N, 2, 1) for j = N-1:N-1)
    EM.@add_obj(c, LV.lv25_sparse_nazareth_trigonometric_objective(x, j, j - K, N, 2, 0) for j = N:N)
    return c
end

@inline LV.lv25_sparse_nazareth_trigonometric_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_sparse_nazareth_trigonometric_size(N),)

@inline LV.lv25_sparse_nazareth_trigonometric_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_sparse_nazareth_trigonometric_recipe(b; kwargs...), LV.lv25_sparse_nazareth_trigonometric_args(b, N)...; prod = prod)
