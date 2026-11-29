@inline function LV.lv18_p32_recipe(
    ::LV.ExaModelsBackend; T = Float64, backend = nothing, kwargs...,
)
    c, N0 = EM.ExaCore(T; backend = backend, kwargs..., nargs = Val(1))
    N = EM.ArgNode1(LV.lv18_p32_round, N0)
    h = one(T) / (N + 1)
    s = EM.ArgNode1(LV.lv18_p32_split, N)
    a = T(1.0e6)
    EM.@add_var(c, x, N; start = EM.ArgNode1(LV.lv18_p32_x0, N))
    con = EM.@add_con(c, LV.lv18_p32_center(x, k, h) for k in 1:N)
    EM.@add_con!(c, con, k => LV.lv18_p32_west(x, k, h) for k in 2:N)
    EM.@add_con!(c, con, k => LV.lv18_p32_east(x, k, h) for k in 1:N-1)
    EM.@add_con!(c, con, k => LV.lv18_p32_jump(k, h, -a) for k in 1:s)
    EM.@add_con!(c, con, k => LV.lv18_p32_jump(k, h, a) for k in s+1:N-1)
    EM.@add_con!(c, con, k => LV.lv18_p32_jump(k, h, -a) for k in N:N)
    return c
end

@inline LV.lv18_p32_args(::LV.ExaModelsBackend, N = 1000) = (LV.lv18_p32_size(N),)

@inline LV.lv18_p32_model(b::LV.ExaModelsBackend, N = 1000; prod = false, kwargs...) =
    EM.ExaModel(LV.lv18_p32_recipe(b; kwargs...), LV.lv18_p32_args(b, N)...; prod = prod)
