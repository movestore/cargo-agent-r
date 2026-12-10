R CTMM Occurrence Distribution

MoveApps name: `ctmm-occ-dist`

This IO type represents the occurrence distribution output from the
ctmm package in R. This IO type consists of a named list with three elements,
in this order:

1. `model`: a list with a fitted ctmm model for each animal.
2. `uds`: a list with a ctmm occurrence distribution for each animal.
3. `data`: a list of ctmm telemetry objects, one for each animal (see also the
   IO type ctmm telemetry list).

The element names are required, because the cargo agent reads the elements by
name.

In ctmm, occurrence distributions are `UD` objects with the same structure as
the utilization distributions used with the CTMM UD with Data IO type. They are
distinguished in R by their `@type` slot, which contains `"occurrence"` for
occurrence distributions and `"range"` for utilization distributions based on
aKDE. Despite their similar structure, the two have distinct biological
interpretations and cannot be substituted for one another. (The ctmm package
itself fails when applying certain functions to occurrence distributions,
even if they work on aKDE-based utilization distributions.) Apps that take this
IO type as input must be able to handle occurrence distributions.

Reference to ctmm package: https://ctmm-initiative.github.io/ctmm/reference/index.html

Reference to details about ctmm model: https://ctmm-initiative.github.io/ctmm/reference/ctmm.fit.html
Reference to details about ctmm occurrence distributions: https://ctmm-initiative.github.io/ctmm/reference/occurrence.html
Reference to details about telemetry object: https://ctmm-initiative.github.io/ctmm/reference/as.telemetry.html
