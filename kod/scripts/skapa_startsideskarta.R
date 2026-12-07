# Startsidesbild baserad på projektets befintliga SCB-kommungeometrier.
# Körs automatiskt av index.qmd vid Quarto-rendering.
# Ritar endast en dekorativ kommungränskarta, inga statistiska värden.

startsides_gis <- here::here("data", "gis", "Kommun_Sweref99TM_region.shp")
if (!file.exists(startsides_gis)) {
  stop("Kunde inte hitta GIS-filen: ", startsides_gis,
       ". Kontrollera mappen data/gis.")
}

startsides_karta <- sf::st_read(startsides_gis, quiet = TRUE)
if (nrow(startsides_karta) != 290L) {
  warning("Startsideskartan innehåller ", nrow(startsides_karta),
          " geometrier (förväntat 290). Kontrollera indelningen.")
}
startsides_karta <- sf::st_transform(startsides_karta, 3006)

startsides_bildmapp <- here::here("webb", "bilder")
dir.create(startsides_bildmapp, recursive = TRUE, showWarnings = FALSE)
startsides_bildfil <- file.path(startsides_bildmapp, "kommuner-startsida.png")

startsides_plot <- ggplot2::ggplot(startsides_karta) +
  ggplot2::geom_sf(fill = "#456d76", color = "#bddadd", linewidth = 0.10) +
  ggplot2::coord_sf(datum = NA, expand = FALSE) +
  ggplot2::theme_void() +
  ggplot2::theme(
    plot.background = ggplot2::element_rect(fill = "transparent", color = NA),
    panel.background = ggplot2::element_rect(fill = "transparent", color = NA),
    plot.margin = ggplot2::margin(4, 4, 4, 4)
  )

# Ragg används redan för figurerna på temasidorna.
ggplot2::ggsave(
  filename = startsides_bildfil,
  plot = startsides_plot,
  device = ragg::agg_png,
  width = 5.2, height = 8.3, units = "in", dpi = 180,
  bg = "transparent"
)

rm(startsides_karta, startsides_plot)
