library(ctmm)
library(purrr)
library(logger)

# `rds` is a list with three elements:
# 1. `model`: a list of fitted ctmm models
# 2. `uds`: a list of ctmm occurrence distributions (UD objects with
#    @type "occurrence" from occurrence())
# 3. `data`: a list of telemetry objects
analyze <- function(rds) {
  root <- NA

  tryCatch({
    if (is.null(rds) || length(rds$data) == 0) {
      log_debug("Analyzing for N = 0")

      root <- mapCtmmODWithDataOutput(n = "empty-result")
    } else {
      log_debug("Analyzing for N >= 1")

      root <- mapCtmmODWithDataOutput(
        n = "non-empty-result",
        animals_total_number = length(rds$data),
        animal_names = unname(map_chr(rds$data, ~ slot(.x, "info")$identity)),
        timezone = unname(map_chr(rds$data, ~ slot(.x, "info")$timezone)),
        projection = unname(map_chr(rds$data, ~ slot(.x, "info")$projection)),
        model = map_chr(rds$model, ~ summary(.x)$name),
        uds = map_chr(rds$uds, ~ slot(.x, "type"))
      )
    }
  },
  error = function(cond) {
    log_error("{cond}")
  },
  warning = function(cond) {
    log_warn("{cond}")
  })

  return(root)
}

mapCtmmODWithDataOutput <- function(n,
                                    animal_names = NA,
                                    animals_total_number = NA,
                                    timezone = NA,
                                    projection = NA,
                                    model = NA,
                                    uds = NA) {
  list(
    n = n,
    animals_total_number = animals_total_number,
    animal_names = animal_names,
    timezone = timezone,
    projection = projection,
    model = model,
    uds = uds
  )
}
