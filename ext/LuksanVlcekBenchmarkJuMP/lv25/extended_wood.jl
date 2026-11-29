function LV.lv25_extended_wood_model(::LV.JuMPBackend, N = 1000; optimizer = nothing, kwargs...)
    N = LV.lv25_extended_wood_size(N)
    m = optimizer === nothing ? JuMP.Model() : JuMP.Model(optimizer)
    JuMP.@variable(m, x[i = 1:N], start = LV.lv25_extended_wood_start(i))
    JuMP.@objective(m, Min,
        sum(LV.lv25_extended_wood_obj1(x, 4i - 3) + LV.lv25_extended_wood_obj2(x, 4i - 2) +
            LV.lv25_extended_wood_obj3(x, 4i - 1) + LV.lv25_extended_wood_obj4(x, 4i) for i in 1:N÷4))
    return m
end
