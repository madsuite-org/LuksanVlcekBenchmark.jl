module LuksanVlcekBenchmarkJuMP

import JuMP
import LuksanVlcekBenchmark
const LV = LuksanVlcekBenchmark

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

end
