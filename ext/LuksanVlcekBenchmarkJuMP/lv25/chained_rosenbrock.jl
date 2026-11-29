function LV.lv25_chained_rosenbrock_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_chained_rosenbrock_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_chained_rosenbrock_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_chained_rosenbrock_objective(x, j) for j in 2:N))
    return m
end
