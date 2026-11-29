# The names of the test20 problems before they took the `lv20_` prefix and the
# names of the report (V-767 Section 5).  Kept for one release.
const DEPRECATED_RENAMES = (
    :rosenrock => :lv20_chained_rosenbrock,
    :wood => :lv20_chained_wood,
    :chained_powell => :lv20_chained_powell_singular,
    :cragg_levy => :lv20_chained_cragg_levy,
    :broyden_tridiagonal => :lv20_generalized_broyden_tridiagonal,
    :broyden_banded => :lv20_generalized_broyden_banded,
    :trigo_tridiagonal => :lv20_trigonometric_tridiagonal,
    :augmented_lagrangian => :lv20_augmented_lagrangian,
    :modified_brown => :lv20_modified_brown,
    :generalized_brown => :lv20_generalized_brown,
    :Chained_HS46 => :lv20_chained_hs46,
    :Chained_HS47 => :lv20_chained_hs47,
    :Chained_HS48 => :lv20_chained_modified_hs48,
    :Chained_HS49 => :lv20_chained_modified_hs49,
    :Chained_HS50 => :lv20_chained_modified_hs50,
    :Chained_HS51 => :lv20_chained_modified_hs51,
    :Chained_HS52 => :lv20_chained_modified_hs52,
    :Chained_HS53 => :lv20_chained_modified_hs53,
)
const DEPRECATED_NAMES = Set{Symbol}()
for (old, new) in DEPRECATED_RENAMES, sfx in (:_model, :_recipe, :_args)
    o, n = Symbol(old, sfx), Symbol(new, sfx)
    push!(DEPRECATED_NAMES, o)
    @eval Base.@deprecate $o(args...; kwargs...) $n(args...; kwargs...)
end
