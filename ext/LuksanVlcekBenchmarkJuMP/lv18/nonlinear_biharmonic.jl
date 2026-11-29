function LV.lv18_nonlinear_biharmonic_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_nonlinear_biharmonic_size(N)
    M = LV.lv18_nonlinear_biharmonic_side(N)
    par = LV.lv18_nonlinear_biharmonic_par(M)
    h = (M + 3) ÷ 2
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 0.0)
    for j in 1:M, i in 1:M
        k = i + (j - 1) * M
        f = LV.lv18_nonlinear_biharmonic_center(x, k, par) +
            LV.lv18_nonlinear_biharmonic_load(x, k, i < h ? par : -par)
        for (di, dj, a) in LV.lv18_nonlinear_biharmonic_stencil
            (1 <= i + di <= M && 1 <= j + dj <= M) || continue
            f += LV.lv18_nonlinear_biharmonic_term(x, k, di + dj * M, a)
        end
        JuMP.@constraint(m, f == 0)
    end
    return m
end
