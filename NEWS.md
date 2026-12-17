# nlmixr2data (development version)

* The `Bolus_1CPT`, `Bolus_2CPT`, `Infusion_1CPT`, `Infusion_2CPT`,
  `Oral_1CPT` and `Oral_2CPT` datasets now use `SS = 0` where they had the
  invalid placeholder `SS = 99`. These rows were already solved as ordinary
  doses, so results do not change; rxode2 can now flag an unsupported `ss`
  value without affecting these datasets (#16).

# nlmixr2data 2.0.9

* Added a `NEWS.md` file to track changes to the package.
