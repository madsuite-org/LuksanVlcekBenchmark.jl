# A recipe applies the reference's size rule to its own argument, so a core
# instantiated with an arbitrary N (as a compiled library model is) is the model
# at the rounded size: `_round` agrees with `_size` wherever `_size` accepts N,
# and rounds a too-small N up to the minimum instead of indexing outside x.
@testset "recipe rounds its size" begin
    b = ExaModelsBackend()
    for name in LuksanVlcekBenchmark.NAMES
        s = string(name)
        endswith(s, "_recipe") || continue
        base = chopsuffix(s, "_recipe")
        size = getfield(LuksanVlcekBenchmark, Symbol(base, "_size"))
        round = getfield(LuksanVlcekBenchmark, Symbol(base, "_round"))
        @testset "$base" begin
            accepted = filter(1:400) do N
                try size(N); true catch err; err isa ArgumentError || rethrow(); false end
            end
            @test !isempty(accepted)
            @test all(N -> round(N) == size(N), accepted)
            @test round(1) == size(first(accepted))
            core = getfield(LuksanVlcekBenchmark, Symbol(s))(b)
            for N in (1, 101, 102, 103)
                raw = ExaModels.ExaModel(core, N)
                ref = ExaModels.ExaModel(core, round(N))
                @test raw.meta.nvar == ref.meta.nvar && raw.meta.ncon == ref.meta.ncon
                @test raw.meta.x0 == ref.meta.x0
                x = ref.meta.x0 .+ 0.01 .* sin.(1:ref.meta.nvar)
                @test NLPModels.obj(raw, x) == NLPModels.obj(ref, x)
            end
        end
    end
end

# The names before the lv20_ prefix still work, with a deprecation warning, and
# are not counted as problems.
@testset "deprecated names" begin
    LVB = LuksanVlcekBenchmark
    @test !any(n -> n in LVB.DEPRECATED_NAMES, LVB.NAMES)
    @test count(n -> endswith(string(n), "_model"), LVB.NAMES) == 144
    old = @test_deprecated LVB.rosenrock_model(ExaModelsBackend(), 100)
    new = LVB.lv20_chained_rosenbrock_model(ExaModelsBackend(), 100)
    @test old.meta.nvar == new.meta.nvar && old.meta.x0 == new.meta.x0
end
