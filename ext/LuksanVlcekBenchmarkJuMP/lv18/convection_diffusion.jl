function LV.lv18_convection_diffusion_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv18_convection_diffusion_size(N)
    M = LV.lv18_convection_diffusion_side(N)
    par = LV.lv18_convection_diffusion_par(M)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[k = 1:N], start = 0.0)
    for j in 1:M, i in 1:M
        k = i + (j - 1) * M
        f = LV.lv18_convection_diffusion_center(x, i, j, M, par)
        i > 1 && (f += LV.lv18_convection_diffusion_backward(x, k, 1, par))
        i < M && (f += LV.lv18_convection_diffusion_forward(x, k, 1, par))
        j > 1 && (f += LV.lv18_convection_diffusion_backward(x, k, M, par))
        j < M && (f += LV.lv18_convection_diffusion_forward(x, k, M, par))
        JuMP.@constraint(m, f == 0)
    end
    return m
end
