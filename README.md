# LuksanVleckBenchmark

[![Build Status](https://github.com/jerryfung110/LuksanVleckBenchmark.jl/actions/workflows/CI.yml/badge.svg?branch=master)](https://github.com/jerryfung110/LuksanVleckBenchmark.jl/actions/workflows/CI.yml?query=branch%3Amaster)
[![Coverage](https://codecov.io/gh/jerryfung110/LuksanVleckBenchmark.jl/branch/master/graph/badge.svg)](https://codecov.io/gh/jerryfung110/LuksanVleckBenchmark.jl)
[![Coverage](https://coveralls.io/repos/github/jerryfung110/LuksanVleckBenchmark.jl/badge.svg?branch=master)](https://coveralls.io/github/jerryfung110/LuksanVleckBenchmark.jl?branch=master)

## Problems

Three sets of problems by Lukšan and Vlček, each matching the authors' Fortran
(https://www.cs.cas.cz/luksan/test.html):

| Set | Names | Problems | Source |
|---|---|---|---|
| Equality-constrained minimization | `lv20_chained_rosenbrock_model`, `lv20_chained_wood_model`, …, `lv20_chained_modified_hs53_model` | 18 | `test20.for`, TR V-767 Section 5 |
| Unconstrained minimization | `lv25_<name>_model` | 82 | `test25.for`, TR V-1064 |
| Systems of nonlinear equations F(x) = 0, posed as equality constraints with no objective | `lv18_<name>_model` | 44 | `test18.for`, TR V-767 Section 4 |

`LuksanVlcekBenchmark.LV20_PROBLEMS`, `LV25_PROBLEMS` and `LV18_PROBLEMS` list the
names in the order of the Fortran; a model is `lv20_<name>_model`, and so on. The
test20 problems were earlier named `rosenrock_model`, `wood_model`, …,
`Chained_HS53_model`; those names still work, with a deprecation warning. Every model takes a requested size `N` and uses the size
the reference uses for it (for example, rounded to an even number or to a
square grid).

## Precompiling models

Each ExaModels model compiles its own code the first time it is built and
evaluated. To store that code in the package images:

```julia
using LuksanVlcekBenchmark
set_precompile(true)
```

Restart Julia. The next `using` rebuilds the images, which takes longer and
makes them larger, and the models then start without compiling. The default is
`false`, which compiles nothing; `set_precompile(false)` turns it off again. The
setting is stored in the active project's `LocalPreferences.toml`.

The CPU code is compiled when ExaModels is loaded. A GPU backend (CUDA, AMDGPU,
oneAPI, or Metal in `Float32`) has its own workload, which runs when that package
is loaded and a device works at precompile time, on Julia 1.12 or newer. oneAPI's
never does, because oneAPI.jl reports no working device during precompilation.

## Compiled library

Every problem is also published as one compiled shared library implementing the
[cnlp ABI](https://cnlplib.madsuite.org), with CPU and CUDA evaluation and
no Julia needed to use it. Each push to `main` updates the `nightly` release, and each
registered version gets its own release:

```sh
cnlp install lv            # the latest version (https://cnlplib.madsuite.org)
cnlp install lv@nightly    # the latest build of main
```

From Julia, through [CNLPLib.jl](https://github.com/madsuite-org/CNLPLib.jl):

```julia
using CNLPLib, MadNLP
madnlp(CNLPModel("@lv", :lv20_chained_wood, 100_000))
```

To build it yourself, with ExaModelsCompiler loaded:
`compile_all(LuksanVlcekBenchmark; path = "lv", bundle = true)` (add `device = :cuda` for
the CUDA tier).
