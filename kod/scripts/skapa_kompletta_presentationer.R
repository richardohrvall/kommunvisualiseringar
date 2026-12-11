# Anvands av de tva QMD-filerna med samtliga grafer.
# Inga statistikdata hamtas. Figurordningen lases fran redan renderade
# temasidor under docs/kod, dvs exakt de grafer som visas pa webbplatsen.

skapa_komplett_presentation <- function(urval = c("nationellt", "cks")) {
  urval <- match.arg(urval)
  teman <- c("demografi", "arbetsmarknad", "ekonomi",
             "socioekonomi", "valfard_service", "demokrati")

  # Quarto-projektet anvander normalt projektroten som arbetskatalog.
  rot <- if (dir.exists(file.path("docs", "kod"))) "." else ".."
  if (!dir.exists(file.path(rot, "docs", "kod"))) {
    stop("Hittar inte docs/kod. Kor presentationen fran Quarto-projektet.")
  }

  bilder <- character()
  antal <- setNames(integer(length(teman)), teman)
  for (tema in teman) {
    sida <- if (urval == "cks") paste0(tema, "_cks") else tema
    htmlfil <- file.path(rot, "docs", "kod", paste0(sida, ".html"))
    if (!file.exists(htmlfil)) {
      stop("Saknar renderad temasida: ", htmlfil,
           ". Rendera temasidan till HTML forst.")
    }

    html <- paste(readLines(htmlfil, warn = FALSE, encoding = "UTF-8"),
                  collapse = "\n")
    taggar <- regmatches(html, gregexpr("<img\\b[^>]*>", html, perl = TRUE))[[1]]
    if (!length(taggar)) stop("Inga bilder hittades i ", htmlfil)

    hamta_src <- function(tag) {
      m <- regmatches(tag, regexec('\\bsrc\\s*=\\s*"([^"]+)"',
                                    tag, perl = TRUE))[[1]]
      if (length(m) >= 2L) m[[2L]] else NA_character_
    }
    src <- vapply(taggar, hamta_src, character(1))
    src <- src[!is.na(src)]
    src <- src[grepl("_files/figure-html/", src, fixed = TRUE)]
    src <- src[grepl("\\.(png|svg)([?#].*)?$", src, ignore.case = TRUE)]
    src <- unique(sub("[?#].*$", "", src))
    src <- sub("^\\./", "", src)

    # PPTX fungerar sakrast med PNG. Varje publikt diagram ska ha en PNG-version.
    src <- sub("\\.svg$", ".png", src, ignore.case = TRUE)
    src <- unique(src)
    if (!length(src)) {
      stop("Inga renderade diagram hittades i ", htmlfil,
           ". Kontrollera att temasidan innehaller PNG-bilder.")
    }
    for (s in src) {
      fysisk_fil <- file.path(rot, "docs", "kod", s)
      if (!file.exists(fysisk_fil)) {
        stop("Saknar bild: ", fysisk_fil,
             ". Rendera om temasidan och kontrollera dess figurmappar.")
      }
      # Bildreferensen maste vara relativ till presentationer/*.qmd.
      bilder <- c(bilder, paste0("../docs/kod/", s))
    }
    antal[[tema]] <- length(src)
  }

  message("Komplett ", urval, ": ", length(bilder), " grafer (",
          paste(names(antal), antal, sep = "=", collapse = ", "), ")")
  # Ett diagram per bild. Inga avsnittsbilder: dessa finns i de kurerade versionerna.
  paste(vapply(bilder, function(bild) {
    paste0("## {.graf-slide}\n\n![](", bild, "){.graf width=\"92%\"}")
  }, character(1)), collapse = "\n\n")
}
