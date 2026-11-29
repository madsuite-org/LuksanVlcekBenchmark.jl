@inline function LV.lv20_chained_rosenbrock_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv20_chained_rosenbrock_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv20_chained_rosenbrock_start, 1:N))
    EM.@add_con(c, LV.lv20_chained_rosenbrock_constraint(x, i) for i = 1:N-2)
    EM.@add_obj(c, LV.lv20_chained_rosenbrock_objective(x, i) for i = 1:N-1)
    return c
end

@inline LV.lv20_chained_rosenbrock_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv20_chained_rosenbrock_size(N),)

@inline LV.lv20_chained_rosenbrock_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv20_chained_rosenbrock_recipe(b; kwargs...), LV.lv20_chained_rosenbrock_args(b, N)...; prod = prod)
