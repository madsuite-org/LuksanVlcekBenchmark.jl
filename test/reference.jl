# Each model against the authors' Fortran (test/reference/README.md).  The
# reference picks its own N for each problem, so each problem is built at that N.
const REFERENCE_ORDER = (:lv20_chained_rosenbrock, :lv20_chained_wood, :lv20_chained_powell_singular, :lv20_chained_cragg_levy,
    :lv20_generalized_broyden_tridiagonal, :lv20_generalized_broyden_banded, :lv20_trigonometric_tridiagonal, :lv20_augmented_lagrangian,
    :lv20_modified_brown, :lv20_generalized_brown, :lv20_chained_hs46, :lv20_chained_hs47, :lv20_chained_modified_hs48,
    :lv20_chained_modified_hs49, :lv20_chained_modified_hs50, :lv20_chained_modified_hs51, :lv20_chained_modified_hs52, :lv20_chained_modified_hs53)

function read_reference(file)
    problems = Dict{Int,Any}()
    current = 0
    for line in eachline(file)
        tag, rest... = split(line)
        if tag == "P"
            current, N, NC = parse.(Int, rest)
            problems[current] = (; N, NC, X = Float64[], C = Float64[], D = Float64[], f = Ref(NaN), g = Ref(NaN))
        elseif tag in ("X", "C", "D")
            push!(getfield(problems[current], Symbol(tag)), parse(Float64, only(rest)))
        else
            getfield(problems[current], tag == "F" ? :f : :g)[] = parse(Float64, only(rest))
        end
    end
    return problems
end

# lv20_generalized_broyden_banded carries the band sums as extra variables `y`; at `y = band(x)`
# the rows defining them vanish and the model is the reference problem.
band_sums(x) = (N = length(x); [sum(x[i] * (1 + x[i]) for i in max(1, j - 5):min(N, j + 1)) for j in 1:N])
full_point(name, x) = name === :lv20_generalized_broyden_banded ? vcat(x, band_sums(x)) : x
extra_rows(name, N) = name === :lv20_generalized_broyden_banded ? N : 0

# Constraint order differs between representations, so rows are compared as a
# sorted multiset of residuals (JuMP moves constants into the bounds).
residuals(m, x) = sort(NLPModels.cons(m, x) .- NLPModels.get_lcon(m))

@testset "reference values (test20.for)" begin
    for file in ("test20_N40.txt", "test20_N41.txt")
        ref = read_reference(joinpath(@__DIR__, "reference", file))
        for (p, name) in enumerate(REFERENCE_ORDER)
            r = ref[p]
            builder = getfield(LuksanVlcekBenchmark, Symbol(name, :_model))
            models = (ExaModels = builder(ExaModelsBackend(), r.N),
                      JuMP = ExaModels.ExaModel(builder(JuMPBackend(), r.N)))
            x = full_point(name, r.X)
            y = full_point(name, r.X .+ 0.1 .* sin.(1:r.N))
            for (backend, m) in pairs(models)
                @testset "$file $name $backend" begin
                    @test get_nvar(m) == length(x)
                    @test get_ncon(m) == r.NC + extra_rows(name, r.N)
                    @test get_x0(m)[1:r.N] ≈ r.X atol = 1e-12
                    @test NLPModels.obj(m, x) ≈ r.f[] rtol = 1e-10
                    @test NLPModels.obj(m, y) ≈ r.g[] rtol = 1e-10
                    zeros_ = zeros(extra_rows(name, r.N))
                    if get_ncon(m) == length(r.C) + length(zeros_)
                        scale = max(1, maximum(abs, r.C))
                        @test residuals(m, x) ≈ sort(vcat(r.C, zeros_)) atol = 1e-10 * scale
                        @test residuals(m, y) ≈ sort(vcat(r.D, zeros_)) atol = 1e-10 * max(1, maximum(abs, r.D))
                    end
                end
            end
        end
    end
end
