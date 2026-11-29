module LuksanVlcekBenchmarkExaModels

import ExaModels
import LuksanVlcekBenchmark
import PrecompileTools
const LV = LuksanVlcekBenchmark
const EM = ExaModels

# `1:arg.N` on a recipe argument. ExaModels leaves these out of `Base.:(:)` because
# extending it invalidates compiled code, so this module keeps its own `:`.
@inline (:)(a...) = Base.:(:)(a...)
@inline (:)(a::EM.AbstractArgNode, b::EM.AbstractArgNode) = EM.ArgNode2(Colon(), a, b)
@inline (:)(a::EM.AbstractArgNode, b::Number) = EM.ArgNode2(Colon(), a, b)
@inline (:)(a::Number, b::EM.AbstractArgNode) = EM.ArgNode2(Colon(), a, b)
@inline floor(a...) = Base.floor(a...)
@inline floor(::Type{T}, a::EM.AbstractArgNode) where {T} = EM.ArgNode1(Base.Fix1(Base.floor, T), a)

# ── Deferred callables in recipes ─────────────────────────────────────────────
#
# Every function a recipe defers — start generators, index-set builders, data
# tables — must be NAMED and owned by THIS PACKAGE: not an anonymous closure,
# not an extension-owned function, not anything in `Main`.  Two independent
# mechanisms require it.  The serialized core carries the function's TYPE,
# which another process can resolve only through the owning package's `PkgId`;
# and an AOT-compiled library calls argument functions by NAME, which only a
# package import makes reachable.  `Base.Fix2` over such a function is fine —
# the wrapper's type parameters stay named.

include("rosenrock.jl")
include("wood.jl")
include("chained_powell.jl")
include("cragg_levy.jl")
include("broyden_tridiagonal.jl")
include("broyden_banded.jl")
include("trigo_tridiagonal.jl")
include("augmented_lagrangian.jl")
include("modified_brown.jl")
include("generalized_brown.jl")
include("Chained_HS46.jl")
include("Chained_HS47.jl")
include("Chained_HS48.jl")
include("Chained_HS49.jl")
include("Chained_HS50.jl")
include("Chained_HS51.jl")
include("Chained_HS52.jl")
include("Chained_HS53.jl")
for dir in ("lv25", "lv18"), file in sort(readdir(joinpath(@__DIR__, dir)))
    include(joinpath(dir, file))
end
include("precompile.jl")

end
