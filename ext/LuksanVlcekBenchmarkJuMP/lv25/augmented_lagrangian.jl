function LV.lv25_augmented_lagrangian_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_augmented_lagrangian_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    p, q, r = LV.lv25_augmented_lagrangian_p, LV.lv25_augmented_lagrangian_q, LV.lv25_augmented_lagrangian_r
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_augmented_lagrangian_start(i))
    JuMP.@objective(m, Min, sum(LV.lv25_augmented_lagrangian_objective(x, i, p, q, r) for i in 1:N÷5))
    return m
end
