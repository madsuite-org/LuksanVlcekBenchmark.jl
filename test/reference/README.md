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
