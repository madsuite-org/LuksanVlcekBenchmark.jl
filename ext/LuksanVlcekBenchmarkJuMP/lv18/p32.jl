function LV.lv18_p32_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_p32_size(N)
    h = 1 / (N + 1)
    s = LV.lv18_p32_split(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = LV.lv18_p32_start(k, N))
    for k in 1:N
        f = LV.lv18_p32_center(x, k, h)
        k > 1 && (f += LV.lv18_p32_west(x, k, h))
        k < N && (f += LV.lv18_p32_east(x, k, h))
        f += LV.lv18_p32_jump(k, h, (k <= s || k == N) ? -1.0e6 : 1.0e6)
        JuMP.@constraint(m, f == 0)
    end
    return m
end
