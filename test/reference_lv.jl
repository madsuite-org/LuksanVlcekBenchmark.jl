# The lv25 and lv18 problems against the authors' Fortran (test/reference/).
# For each problem the reference records the size it uses for a requested N,
# the starting point, and either the objective (test25) or every equation
# (test18) at the starting point and two other points.

function read_lv_reference(file)
    problems = Dict{Int,Any}()
    current = 0
    for line in eachline(file)
        tag, rest... = split(line)
        if tag == "P"
            current = parse(Int, rest[1])
            problems[current] = Dict{String,Any}("N" => parse(Int, rest[2]), "rest" => rest[3:end])
        else
            problems[current][tag] = parse.(Float64, rest)
        end
    end
    return problems
end

# The three points the reference evaluates at.
lv_points(x) = (x, x .+ 0.1 .* sin.(1:length(x)), x .+ 0.3 .* cos.(2 .* (1:length(x))))


# A JuMP model evaluated by JuMP itself (no conversion, which would compile a
# second ExaModel per problem): its size, start, objective and the residuals of
# its equality constraints at a point.
struct JuMPView
    m::JuMP.Model
    vars::Vector{JuMP.VariableRef}
end
JuMPView(m::JuMP.Model) = JuMPView(m, JuMP.all_variables(m))
_val(v::JuMPView, x) = vr -> x[JuMP.index(vr).value]
lv_nvar(v::JuMPView) = length(v.vars)
lv_x0(v::JuMPView) = JuMP.start_value.(v.vars)
lv_obj(v::JuMPView, x) = JuMP.value(_val(v, x), JuMP.objective_function(v.m))
_eqs(v::JuMPView) = JuMP.all_constraints(v.m; include_variable_in_set_constraints = false)
lv_ncon(v::JuMPView) = length(_eqs(v))
lv_res(v::JuMPView, x) = [JuMP.value(_val(v, x), JuMP.constraint_object(c).func) -
                          MOI.constant(JuMP.constraint_object(c).set) for c in _eqs(v)]
lv_nvar(m::ExaModels.ExaModel) = get_nvar(m)
lv_x0(m::ExaModels.ExaModel) = get_x0(m)
lv_obj(m::ExaModels.ExaModel, x) = NLPModels.obj(m, x)
lv_ncon(m::ExaModels.ExaModel) = get_ncon(m)
lv_res(m::ExaModels.ExaModel, x) = NLPModels.cons(m, x) .- NLPModels.get_lcon(m)

# The recipe is open: it declares one argument and its size is an expression.
function test_lv_recipe(prefix, name)
    core = getfield(LuksanVlcekBenchmark, Symbol(prefix, name, :_recipe))(ExaModelsBackend())
    @test core.nargs === Val(1)
    @test core.nvar isa ExaModels.AbstractArgNode
end

lv_selected(set) = (s = get(ENV, "LV_PROBLEMS", ""); isempty(s) ? nothing : split(s, ","))

function test_lv25(N0)
    ref = read_lv_reference(joinpath(@__DIR__, "reference", "test25_N$N0.txt"))
    sel = lv_selected("lv25")
    for (k, name) in enumerate(LuksanVlcekBenchmark.LV25_PROBLEMS)
        full = Symbol(:lv25_, name, :_model)
        sel === nothing || string(full)[1:end-6] in sel || continue
        isdefined(LuksanVlcekBenchmark, full) || (@test_broken false; continue)
        r = ref[k]
        N = r["N"]
        f = parse.(Float64, r["rest"])
        builder = getfield(LuksanVlcekBenchmark, full)
        N0 == 64 && test_lv_recipe(:lv25_, name)
        for (backend, m) in (("ExaModels", builder(ExaModelsBackend(), N0)),
                             ("JuMP", JuMPView(builder(JuMPBackend(), N0))))
            @testset "lv25_$name N0=$N0 $backend" begin
                @test lv_nvar(m) == N
                @test lv_ncon(m) == 0
                @test lv_x0(m) ≈ r["X"] atol = 1e-12
                for (x, fref) in zip(lv_points(r["X"]), f)
                    @test lv_obj(m, x) ≈ fref rtol = 1e-10 atol = 1e-12
                end
            end
        end
    end
end

function test_lv18(N0)
    ref = read_lv_reference(joinpath(@__DIR__, "reference", "test18_N$N0.txt"))
    sel = lv_selected("lv18")
    for (k, name) in enumerate(LuksanVlcekBenchmark.LV18_PROBLEMS)
        full = Symbol(:lv18_, name, :_model)
        sel === nothing || string(full)[1:end-6] in sel || continue
        isdefined(LuksanVlcekBenchmark, full) || (@test_broken false; continue)
        r = ref[k]
        N = r["N"]
        builder = getfield(LuksanVlcekBenchmark, full)
        N0 == 64 && test_lv_recipe(:lv18_, name)
        for (backend, m) in (("ExaModels", builder(ExaModelsBackend(), N0)),
                             ("JuMP", JuMPView(builder(JuMPBackend(), N0))))
            @testset "lv18_$name N0=$N0 $backend" begin
                @test lv_nvar(m) == N
                @test lv_ncon(m) == length(r["F"])
                @test lv_x0(m) ≈ r["X"] atol = 1e-12
                if lv_ncon(m) == length(r["F"])
                    # Equation order is representation-dependent: compare the
                    # residuals as a sorted multiset (JuMP keeps constants in
                    # the bounds, so residual = body - lcon).
                    for (x, Fref) in zip(lv_points(r["X"]), (r["F"], r["G"], r["H"]))
                        res = sort(lv_res(m, x))
                        @test res ≈ sort(Fref) atol = 1e-10 * max(1, maximum(abs, Fref))
                    end
                    @test lv_obj(m, r["X"]) == 0
                end
            end
        end
    end
end

@testset "reference values (test25.for, test18.for)" begin
    for N0 in (64, 100)
        test_lv25(N0)
        test_lv18(N0)
    end
end
