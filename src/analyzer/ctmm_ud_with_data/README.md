R CTMM UD with Data and Model

MoveApps name: `ctmm-ud-with-data`

**Deprecated.** This IO type is replaced by two separate IO types: the
**R CTMM Range Distribution** (`ctmm-range-dist`) IO type for range
distributions from AKDE, and the **R CTMM Occurrence Distribution**
(`ctmm-occ-dist`) IO type for occurrence distributions from Kriging. New Apps
should use one of those instead.

This IO type represents the utilization distribution (UD) output from the
ctmm package in R. This IO type consists of a named list with three elements,
in this order:

1. `model`: a list with a fitted ctmm model for each animal.
2. `uds`: a list with a ctmm utilization distribution for each animal.
3. `data`: a list of ctmm telemetry objects, one for each animal (see also the
   R CTMM Telemetry List IO type, `ctmm-telemetry-list`).

The element names are required, because the cargo agent reads the elements by
name.

In ctmm, utilization distributions are `UD` objects with the same structure as
the occurrence distributions used with the R CTMM Occurrence Distribution
(`ctmm-occ-dist`) IO type. They are
distinguished in R by their `@type` slot, which contains `"range"` for
utilization distributions based on aKDE and `"occurrence"` for occurrence
distributions produced by Kriging. Despite their similar structure, the two have
distinct biological interpretations and cannot be substituted for one another.
Apps that take this IO type as input must be able to handle utilization
distributions as produced by aKDE.

Reference to ctmm package: https://ctmm-initiative.github.io/ctmm/reference/index.html

Reference to details about ctmm model: https://ctmm-initiative.github.io/ctmm/reference/ctmm.fit.html
Reference to details about ctmm utilization distributions: https://ctmm-initiative.github.io/ctmm/reference/akde.html
Reference to details about telemetry object: https://ctmm-initiative.github.io/ctmm/reference/as.telemetry.html
