R CTMM Occurrence Distribution (OD) with Data and Model

This IO type represents the occurrence distribution output from the
ctmm package in R. This IO type consists of a named list with three elements,
in this order:

1. `model`: a list with a fitted ctmm model for each animal.
2. `uds`: a list with a ctmm occurrence distribution for each animal.
3. `data`: a list of ctmm telemetry objects, one for each animal (see also the
   IO type ctmm telemetry list).

The element names are required, because the cargo agent reads the elements by
name.

Occurrence distributions are a type of utilization distribution. In ctmm,
occurrence distributions are `UD` objects with a `@type` value of
`"occurrence"` and are produced by Kriging.

These are not to be confused with range distributions, which are represented
by the **CTMM Range Distribution (RD) with Data and Model** IO type. Range
distributions are a different kind of utilization distribution, but have a
distinct biological interpretation from occurrence distributions. The two
cannot be substituted for one another. (The ctmm package itself fails when
applying certain functions to occurrence distributions, even if they work on
range distributions.)

Apps that take the **CTMM Occurrence Distribution (OD) with Data and Model** IO
type as input must be able to handle occurrence distributions as produced by
Kriging.

Reference to ctmm package: https://ctmm-initiative.github.io/ctmm/reference/index.html

Reference to details about ctmm model: https://ctmm-initiative.github.io/ctmm/reference/ctmm.fit.html
Reference to details about ctmm occurrence distributions: https://ctmm-initiative.github.io/ctmm/reference/occurrence.html
Reference to details about telemetry object: https://ctmm-initiative.github.io/ctmm/reference/as.telemetry.html
