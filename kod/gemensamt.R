
# Gemensamma definitioner för kommunvisualiseringarna

# CKS-kommunerna
cks_namn <- c(
  "0509" = "Ödeshög",
  "0512" = "Ydre",
  "0513" = "Kinda",
  "0560" = "Boxholm",
  "0561" = "Åtvidaberg",
  "0562" = "Finspång",
  "0563" = "Valdemarsvik",
  "0580" = "Linköping",
  "0581" = "Norrköping",
  "0582" = "Söderköping",
  "0583" = "Motala",
  "0584" = "Vadstena",
  "0586" = "Mjölby",
  "0687" = "Tranås")

cks_koder <- names(cks_namn)


# Tillväxtverkets kommuntyper 2026
tillvaxt26 <- read_excel(here("data", "indelningar",
                              "KommuntyperStadLand_2026.xlsx"),
                         skip = 1) |>
  clean_names() |>
  transmute(llkk = str_pad(as.character(kommunkod), 4, pad = "0"),
            kommuntyp = kommuntyper_2026_namn_sl3_2026,
            kommuntyp6 = x6_kommuntyper_namn_2026_sl6kn_2026_namn)


# Färger för de tre kommuntyperna
farger_grupp <- c(
  "Storstadskommuner" = cks_colors$coral,
  "Blandade kommuner" = cks_colors$blue,
  "Landsbygdskommuner" = cks_colors$dark)


# Färger för de sex kommuntyperna
farger_grupp6 <- c(
  "Storstadskommuner" = cks_colors$coral,
  "Täta blandade kommuner" = "#0072B2",
  "Glesa blandade kommuner" = "#56B4E9",
  "Tätortsnära landsbygdskommuner" = "#009E73",
  "Glesa landsbygdskommuner" = "#CC79A7",
  "Mycket glesa landsbygdskommuner" = cks_colors$dark)
