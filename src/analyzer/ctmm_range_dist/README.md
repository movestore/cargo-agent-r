R CTMM Range Distribution

MoveApps name: `ctmm-range-dist`

This IO type represents the range distribution output from the
ctmm package in R. This IO type consists of a named list with three elements,
in this order:

1. `model`: a list with a fitted ctmm model for each animal.
2. `uds`: a list with a ctmm range distribution for each animal.
3. `data`: a list of ctmm telemetry objects, one for each animal (see also the
   R CTMM Telemetry List IO type, `ctmm-telemetry-list`).

The element names are required, because the cargo agent reads the elements by
name.

Range distributions are a type of utilization distribution. In ctmm, range
distributions are `UD` objects with a `@type` value of `"range"` and are
produced by autocorrelated kernel density estimation (AKDE).

These are not to be confused with occurrence distributions, which are
represented by the **R CTMM Occurrence Distribution** (`ctmm-occ-dist`) IO
type. Occurrence distributions are a different kind of utilization
distribution, but have a distinct biological interpretation from range
distributions. The two cannot be substituted for one another.

Apps that take the **R CTMM Range Distribution** (`ctmm-range-dist`) IO type
as input must be able to handle range distributions as produced by AKDE.

Reference to ctmm package: https://ctmm-initiative.github.io/ctmm/reference/index.html

Reference to details about ctmm model: https://ctmm-initiative.github.io/ctmm/reference/ctmm.fit.html
Reference to details about ctmm range distributions: https://ctmm-initiative.github.io/ctmm/reference/akde.html
Reference to details about telemetry object: https://ctmm-initiative.github.io/ctmm/reference/as.telemetry.html
