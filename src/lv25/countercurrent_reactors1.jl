# Countercurrent reactors problem 1 (modified): V-1064 Problem 39, test25.for NEXT = 39.
# f = 1/2 sum of the squared equations of lv18_countercurrent_reactors1 (V-767
# Problem 4.1), the same starting point and size rule.

function lv25_countercurrent_reactors1_model end
function lv25_countercurrent_reactors1_recipe end
function lv25_countercurrent_reactors1_args end
lv25_countercurrent_reactors1_size(N) = lv18_countercurrent_reactors1_size(N)
@inline lv25_countercurrent_reactors1_start(i) = lv18_countercurrent_reactors1_start(i)
const lv25_countercurrent_reactors1_a = lv18_countercurrent_reactors1_a
@inline lv25_countercurrent_reactors1_first(x, a) = 0.5 * lv18_countercurrent_reactors1_first(x, a)^2
@inline lv25_countercurrent_reactors1_second(x, a) = 0.5 * lv18_countercurrent_reactors1_second(x, a)^2
@inline lv25_countercurrent_reactors1_odd(x, a, k) = 0.5 * lv18_countercurrent_reactors1_odd(x, a, k)^2
@inline lv25_countercurrent_reactors1_even(x, a, k) = 0.5 * lv18_countercurrent_reactors1_even(x, a, k)^2
@inline lv25_countercurrent_reactors1_penultimate(x, a, n) = 0.5 * lv18_countercurrent_reactors1_penultimate(x, a, n)^2
@inline lv25_countercurrent_reactors1_last(x, a, n) = 0.5 * lv18_countercurrent_reactors1_last(x, a, n)^2
