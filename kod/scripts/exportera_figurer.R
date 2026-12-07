# Samla figur-filer efter Quarto-rendering.
# Kör från projektets rot: Rscript kod/scripts/exportera_figurer.R
# Nationellt: resultat/<tema>/nationellt/
# CKS:        resultat/<tema>/cks/

rot <- here::here()

teman <- c("demografi", "arbetsmarknad", "ekonomi",
           "socioekonomi", "valfard_service", "demokrati")

# För nationella sidor används ursprungliga figurvägar.
# För CKS-sidor får figurerna en separat mapp under samma tema.
sidor <- data.frame(
  filnamn = c(teman, paste0(teman, "_cks")),
  tema = rep(teman, 2),
  urval = rep(c("nationellt", "cks"), each = length(teman)),
  stringsAsFactors = FALSE
)

for (i in seq_len(nrow(sidor))) {
  filnamn <- sidor$filnamn[[i]]
  tema <- sidor$tema[[i]]
  urval <- sidor$urval[[i]]

  figmapp <- file.path(rot, "docs", "kod", paste0(filnamn, "_files"))
  if (!dir.exists(figmapp)) {
    message("Ingen genererad figurmapp: ", figmapp)
    next
  }

  filer <- list.files(figmapp, pattern = "\\.(png|svg)$",
                      recursive = TRUE, full.names = TRUE,
                      ignore.case = TRUE)
  mal <- file.path(rot, "resultat", tema, urval)
  if (length(filer) == 0) {
    message(filnamn, ": inga PNG- eller SVG-filer hittades")
    next
  }

  dir.create(mal, recursive = TRUE, showWarnings = FALSE)
  lyckades <- file.copy(filer, file.path(mal, basename(filer)),
                        overwrite = TRUE)
  message(filnamn, ": kopierade ", sum(lyckades), "/",
          length(filer), " filer till ", mal)
}
