# Replace the SS = 99 placeholder with 0 (no steady state) in the
# Bolus/Infusion/Oral datasets; the rows were already solved as ordinary doses.
# Run from the package root: Rscript data-raw/ss-placeholder.R
for (.name in c("Bolus_1CPT", "Bolus_2CPT", "Infusion_1CPT", "Infusion_2CPT",
                "Oral_1CPT", "Oral_2CPT")) {
  .file <- file.path("data", paste0(.name, ".rda"))
  .env <- new.env()
  load(.file, envir = .env)
  .d <- .env[[.name]]
  .d$SS[.d$SS == 99L] <- 0L
  assign(.name, .d, envir = .env)
  save(list = .name, envir = .env, file = .file, compress = "bzip2")
}
