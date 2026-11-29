# Reference values from the authors' Fortran

`test20_N40.txt` and `test20_N41.txt` are the output of `test20_driver.f` linked
against `test20.for`, the Fortran implementation of these 18 problems by Lukšan
and Vlček (https://www.cs.cas.cz/luksan/opt/test20.for):

```sh
gfortran -std=legacy -o drv test20_driver.f test20.for
echo 40 | ./drv > test20_N40.txt
echo 41 | ./drv > test20_N41.txt
```

For each problem `NEXT = 1, …, 18` the driver records the size after the
reference's own adjustment (`P NEXT N NC`), the starting point (`X`), the
objective at the starting point (`F`) and at `y = x0 + 0.1 sin(i)` (`G`), and
every constraint at both points (`C`, `D`).

`test25_N64.txt`, `test25_N100.txt` (sparse unconstrained minimization,
`test25.for`) and `test18_N64.txt`, `test18_N100.txt` (sparse nonlinear
equations, `test18.for`) come from `test25_driver.f` and `test18_driver.f`
the same way, with `echo 64` and `echo 100`. For each problem they record
`P NEXT N ...`, the starting point `X`, and then either the objective at
`x0`, `x0 + 0.1 sin(i)` and `x0 + 0.3 cos(2i)` (test25, on the `P` line) or
every equation at those three points (test18, `F`, `G`, `H`). `test25.for`
needs `UXVSET` (set a vector to a scalar), which the driver supplies.

In `TIUS25` of `test25.for`, problems 62 (Bratu) and 65 (porous medium) divide
by the integer argument `M` where the grid side `MM` is meant, so their values
depend on the previous call; `TIUD25` in the same file uses `MM`. The data here
were generated with those two lines (`PAR=6.8D 0/DBLE(M+1)**2` and
`X(K)=1.0D 0-DBLE(I)*DBLE(J)/DBLE(M+1)**2`) changed to `MM`, which changes
only those two problems.
