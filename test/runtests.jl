using Test
using ExaModels
using ExaModelsCompiler
import CNLPLib
using JuMP
using NLPModels
using MadNLP
using KernelAbstractions
using Logging: Warn
using Preferences: load_preference
using SparseArrays
using LuksanVlcekBenchmark
using CUDA
using LuksanVlcekBenchmark: ExaModelsBackend, JuMPBackend

# Build list of ExaModels backends to test
const BACKENDS = Any[nothing, CPU()]

if CUDA.functional()
    push!(BACKENDS, CUDABackend())
    @info "CUDA backend enabled"
end

# Small N for test speed
const N_TEST = 100

function make_exa_model(model_func, N, backend)
    if backend === nothing
        return model_func(ExaModelsBackend(), N; prod = true)
    else
        return model_func(ExaModelsBackend(), N; backend = backend, prod = true)
    end
end

# Constraint order is representation-dependent: the native models and the
# JuMP-converted reference may declare the same constraints in different order.
# Match rows by their (residual, Jacobian row) signature; returns p such that
# row p[i] of the tested model corresponds to reference row i, or nothing.
function row_permutation(Jw, rw, Jref, rref; atol = 1e-8)
    n = length(rref)
    used = falses(n)
    p = zeros(Int, n)
    for i = 1:n
        found = 0
        for j = 1:n
            used[j] && continue
            if isapprox(rw[j], rref[i]; atol = atol) &&
               isapprox(view(Jw, j, :), view(Jref, i, :); atol = atol)
                found = j
                break
            end
        end
        found == 0 && return nothing
        used[found] = true
        p[i] = found
    end
    return p
end

function test_model(name, model_func)
    @testset "$name" begin
        # Build JuMP model once and convert to ExaModel for callback reference
        m_jump = model_func(JuMPBackend(), N_TEST)
        @test m_jump isa JuMP.Model
        m_ref = ExaModels.ExaModel(m_jump; prod = true)

        nvar   = get_nvar(m_ref)
        ncon   = get_ncon(m_ref)
        nnzj   = get_nnzj(m_ref)
        nnzh   = get_nnzh(m_ref)
        x0     = copy(get_x0(m_ref))
        # Nonzero multipliers so the Lagrangian Hessian comparison covers the
        # constraints' second-order terms and jtprod is nontrivial (both are
        # sums over constraints, hence invariant to constraint order).
        y0     = ones(Float64, ncon)

        # Reference sparse structures
        jac_rows_ref = zeros(Int, nnzj);  jac_cols_ref = zeros(Int, nnzj)
        hess_rows_ref = zeros(Int, nnzh); hess_cols_ref = zeros(Int, nnzh)
        jac_structure!(m_ref, jac_rows_ref, jac_cols_ref)
        hess_structure!(m_ref, hess_rows_ref, hess_cols_ref)
        jac_vals_ref  = zeros(Float64, nnzj)
        hess_vals_ref = zeros(Float64, nnzh)
        jac_coord!(m_ref, x0, jac_vals_ref)
        hess_coord!(m_ref, x0, y0, hess_vals_ref)
        J_ref = sparse(jac_rows_ref, jac_cols_ref, jac_vals_ref, ncon, nvar)
        H_ref = sparse(hess_rows_ref, hess_cols_ref, hess_vals_ref, nvar, nvar)

        # Solve JuMP model with MadNLP as reference
        r_ref = madnlp(m_ref; print_level = MadNLP.ERROR)

        for backend in BACKENDS
            @testset "backend=$backend" begin
                m_exa = make_exa_model(model_func, N_TEST, backend)
                @test m_exa isa ExaModels.ExaModel

                # WrapperNLPModel copies GPU results to CPU for uniform access
                m_w = ExaModels.WrapperNLPModel(m_exa)

                # Dimension check.  nnzj/nnzh are deliberately NOT compared:
                # the partially compressed COO length is representation-dependent,
                # so the native models and the JuMP-converted reference may carry
                # different duplicate counts; the assembled matrices are compared
                # below instead.
                @test get_nvar(m_w) == nvar
                @test get_ncon(m_w) == ncon

                # --- Callback accuracy vs JuMP reference ---
                @test NLPModels.obj(m_w, x0) ≈ NLPModels.obj(m_ref, x0) atol = 1e-6 rtol = 1e-8
                @test NLPModels.grad(m_w, x0) ≈ NLPModels.grad(m_ref, x0) atol = 1e-6 rtol = 1e-8
                if ncon > 0
                    @test NLPModels.jtprod(m_w, x0, y0) ≈ NLPModels.jtprod(m_ref, x0, y0) atol = 1e-6 rtol = 1e-8
                    @test NLPModels.hprod(m_w, x0, y0, x0) ≈ NLPModels.hprod(m_ref, x0, y0, x0) atol = 1e-6 rtol = 1e-8
                end

                # --- Row-space comparisons: residuals, jprod, Jacobian ---
                # Compare bound-relative residuals (JuMP moves constraint
                # constants into lcon/ucon, the native models keep them in the
                # body) after matching rows, since constraint order is
                # representation-dependent.
                if ncon > 0
                    nnzj_w = get_nnzj(m_w)
                    jac_rows = zeros(Int, nnzj_w); jac_cols = zeros(Int, nnzj_w)
                    jac_structure!(m_w, jac_rows, jac_cols)
                    jac_vals = zeros(Float64, nnzj_w)
                    jac_coord!(m_w, x0, jac_vals)
                    J = Matrix(sparse(jac_rows, jac_cols, jac_vals, ncon, nvar))
                    Jr = Matrix(J_ref)
                    resid_w = NLPModels.cons(m_w, x0) .- NLPModels.get_lcon(m_w)
                    resid_ref = NLPModels.cons(m_ref, x0) .- NLPModels.get_lcon(m_ref)
                    p = row_permutation(J, resid_w, Jr, resid_ref; atol = 1e-6)
                    @test p !== nothing
                    if p !== nothing
                        @test resid_w[p] ≈ resid_ref atol = 1e-6 rtol = 1e-8
                        @test NLPModels.jprod(m_w, x0, x0)[p] ≈ NLPModels.jprod(m_ref, x0, x0) atol = 1e-6 rtol = 1e-8
                        @test J[p, :] ≈ Jr atol = 1e-6 rtol = 1e-8
                    end
                end

                # --- Hessian structure and values ---
                nnzh_w = get_nnzh(m_w)
                hess_rows = zeros(Int, nnzh_w); hess_cols = zeros(Int, nnzh_w)
                hess_structure!(m_w, hess_rows, hess_cols)
                hess_vals = zeros(Float64, nnzh_w)
                hess_coord!(m_w, x0, y0, hess_vals)
                H = sparse(hess_rows, hess_cols, hess_vals, nvar, nvar)
                @test Matrix(H) ≈ Matrix(H_ref) atol = 1e-6 rtol = 1e-8

                # --- Solver convergence ---
                # Model identity is established by the pointwise callback and
                # matrix comparisons above.  The converged point is NOT compared
                # across representations: these problems are nonconvex, and
                # constraint ordering and platform rounding can steer the
                # interior-point iterates into different local minima (observed
                # for lv20_chained_cragg_levy: same model, different basins on x64 vs arm64).
                r_exa = madnlp(m_exa; print_level = MadNLP.ERROR)
                @test r_exa.status == MadNLP.SOLVE_SUCCEEDED
                @test r_ref.status == MadNLP.SOLVE_SUCCEEDED
            end
        end
    end
end

# A recipe is the model's structure with its size left open; `*_args` supplies
# the values that close it.  Two properties are worth testing that `*_model`
# alone cannot show, because `*_model` is defined as the two composed:
#
#   1. the core really is open — it declares its arity and its variable count is
#      an expression rather than a number;
#   2. it is not consumed by being used.  One core has to instantiate at any
#      size, repeatedly, and the model built from it has to be the same model
#      the JuMP formulation describes at that size — which is an independent
#      reference, not the ExaModels path checking itself.
function test_recipe(name, N_list)
    @testset "$(name) recipe" begin
        recipe = getfield(LuksanVlcekBenchmark, Symbol(name, "_recipe"))
        args = getfield(LuksanVlcekBenchmark, Symbol(name, "_args"))
        builder = getfield(LuksanVlcekBenchmark, Symbol(name, "_model"))

        core = recipe(ExaModelsBackend())
        @test core.nargs === Val(1)
        @test core.nvar isa ExaModels.AbstractArgNode

        first_model = nothing
        for N in N_list
            m = ExaModels.ExaModel(core, args(ExaModelsBackend(), N)...)
            r = ExaModels.ExaModel(builder(JuMPBackend(), N))
            @test m.meta.nvar == r.meta.nvar
            @test m.meta.ncon == r.meta.ncon
            # The starting point itself, not just values evaluated at the
            # reference's x0 — a mis-ported `*_start` otherwise surfaces only
            # as a solver converging in a different basin.
            @test m.meta.x0 ≈ r.meta.x0 atol = 1e-10
            x = copy(r.meta.x0)
            @test NLPModels.obj(m, x) ≈ NLPModels.obj(r, x) atol = 1e-6 rtol = 1e-8
            @test NLPModels.grad(m, x) ≈ NLPModels.grad(r, x) atol = 1e-6 rtol = 1e-8
            N == first(N_list) && (first_model = m)
        end

        # Used twice at the same size, after being used at another, the core
        # still yields exactly what it did the first time.
        again = ExaModels.ExaModel(core, args(ExaModelsBackend(), first(N_list))...)
        @test again.meta.nvar == first_model.meta.nvar
        @test again.meta.ncon == first_model.meta.ncon
        @test again.meta.x0 == first_model.meta.x0
    end
end

function runtests()
    @testset "LuksanVlcekBenchmark" begin
        # NAMES also carries `*_recipe` and `*_args` now; the model entry is the
        # one that names a problem.
        for name in LuksanVlcekBenchmark.NAMES
            endswith(string(name), "_model") || continue
            model_func = getfield(LuksanVlcekBenchmark, name)
            # The lv25 and lv18 problems are checked against the reference
            # values in reference_lv.jl, which also tests their recipes;
            # solving all of them here would add some 250 solves, several of
            # them hard by design.
            (startswith(string(name), "lv25_") || startswith(string(name), "lv18_")) && continue
            test_model(string(name), model_func)
            test_recipe(chopsuffix(string(name), "_model"), (N_TEST, N_TEST + 37))
        end
    end
end

runtests()

include("reference.jl")
include("reference_lv.jl")
include("recipe_size.jl")

@testset "precompile preference" begin
    LVB = LuksanVlcekBenchmark
    @test LVB.PRECOMPILE === load_preference(LVB, "precompile", false)

    project_prefs = joinpath(dirname(Base.active_project()), "LocalPreferences.toml")
    before = isfile(project_prefs) ? read(project_prefs) : nothing
    try
        @test set_precompile(true) === true
        @test load_preference(LVB, "precompile") === true
        @test set_precompile(false) === false
        @test load_preference(LVB, "precompile") === false
    finally
        before === nothing ? rm(project_prefs; force = true) : write(project_prefs, before)
    end

    # A problem that throws is skipped with a warning, so running clean means
    # no warning at all.
    # Each workload compiles every callback of every model it is given; over
    # all 144 problems that is more than CI time allows, so these run over
    # the test20 problems.
    test20 = filter(n -> startswith(string(n), "lv20_"), LVB.NAMES)
    @test_logs min_level = Warn LVB._precompile_workload(nothing; names = test20)
    @test_logs min_level = Warn LVB._precompile_workload(nothing; T = Float32, names = test20)
    @test_logs min_level = Warn LVB._precompile_workload(CPU(); names = test20)
    @test_logs (:warn, r"skipping") match_mode = :any LVB._precompile_workload(nothing; T = String)
end

# `compile_all` compiles the package's problems into one shared library.  It is
# expensive, so this stays plain: call it with its defaults, then check that a
# model out of the resulting library is the model it should be.  The read-back
# is at a size the library was not compiled for, since a model that only answers
# at its compile-time size is not a recipe.
@testset "compile_all" begin
    # The default `path = "@lv"` installs onto the CNLPLib search path, which
    # only exists if CNLPLIB_PATH (or the older CNLPMODELS_PATH) is set.  Point it at a temporary directory so
    # the call stays the plain default one without writing into the user's depot.
    dir = mktempdir()
    r = withenv("CNLPLIB_PATH" => dir, "CNLPMODELS_PATH" => dir) do
        # Only the two models read back below; the library workflow builds all of them.
        ExaModelsCompiler.compile_all(LuksanVlcekBenchmark; only = (:lv20_chained_rosenbrock, :lv20_chained_wood))
    end
    @test isfile(r.libpath)
    lib = CNLPLib.load(r.libpath)

    b = ExaModelsBackend()
    for name in (:lv20_chained_rosenbrock, :lv20_chained_wood)
        m = CNLPLib.CNLPModel(lib, getfield(LuksanVlcekBenchmark, Symbol(name, :_args))(b, 137)...;
                                 prefix = String(name))
        ref = getfield(LuksanVlcekBenchmark, Symbol(name, :_model))(b, 137)
        @test m.meta.nvar == ref.meta.nvar
        @test m.meta.ncon == ref.meta.ncon
        @test m.meta.x0 == ref.meta.x0
        x = ref.meta.x0 .+ 0.001 .* (1:ref.meta.nvar)
        @test NLPModels.obj(m, x) == NLPModels.obj(ref, x)
        @test NLPModels.grad(m, x) == NLPModels.grad(ref, x)
    end
end
