@inline function LV.lv25_extended_rosenbrock_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv25_extended_rosenbrock_round, N0)
    EM.@add_var(c, x, N; start = Base.Generator(LV.lv25_extended_rosenbrock_start, 1:N))
    EM.@add_obj(c, LV.lv25_extended_rosenbrock_objective(x, i) for i = 1:N÷2)
    return c
end

@inline LV.lv25_extended_rosenbrock_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv25_extended_rosenbrock_size(N),)

@inline LV.lv25_extended_rosenbrock_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv25_extended_rosenbrock_recipe(b; kwargs...), LV.lv25_extended_rosenbrock_args(b, N)...; prod = prod)
