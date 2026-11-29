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
        for (backend, m) in (("ExaModels", builder(ExaModelsBackend(), N0)),
                             ("JuMP", ExaModels.ExaModel(builder(JuMPBackend(), N0))))
            @testset "lv25_$name N0=$N0 $backend" begin
                @test get_nvar(m) == N
                @test get_ncon(m) == 0
                @test get_x0(m) ≈ r["X"] atol = 1e-12
                for (x, fref) in zip(lv_points(r["X"]), f)
                    @test NLPModels.obj(m, x) ≈ fref rtol = 1e-10 atol = 1e-12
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
        for (backend, m) in (("ExaModels", builder(ExaModelsBackend(), N0)),
                             ("JuMP", ExaModels.ExaModel(builder(JuMPBackend(), N0))))
            @testset "lv18_$name N0=$N0 $backend" begin
                @test get_nvar(m) == N
                @test get_ncon(m) == length(r["F"])
                @test get_x0(m) ≈ r["X"] atol = 1e-12
                if get_ncon(m) == length(r["F"])
                    # Equation order is representation-dependent: compare the
                    # residuals as a sorted multiset (JuMP keeps constants in
                    # the bounds, so residual = body - lcon).
                    for (x, Fref) in zip(lv_points(r["X"]), (r["F"], r["G"], r["H"]))
                        res = sort(NLPModels.cons(m, x) .- NLPModels.get_lcon(m))
                        @test res ≈ sort(Fref) atol = 1e-10 * max(1, maximum(abs, Fref))
                    end
                    @test NLPModels.obj(m, r["X"]) == 0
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
