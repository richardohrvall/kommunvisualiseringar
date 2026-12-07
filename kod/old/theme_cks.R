
library(ggplot2)

# ------------------------------------------------------------
# CKS – Grafiskt tema
# ------------------------------------------------------------

cks_colors <- list(
  coral  = "#FF6442",
  dark   = "#303438",
  grey   = "#697379",
  light  = "#F2F2EF",
  blue   = "#386A81",
  green  = "#81A8A1",
  grid   = "#ECEEEE",
  border = "#AAB0B3"
)

theme_cks <- function(base_size = 14,
                      base_family = "Barlow",
                      grid_x = FALSE,
                      grid_y = TRUE) {
  
  theme_minimal(
    base_size = base_size,
    base_family = base_family
  ) +
    theme(
      # Allmän typografi
      text = element_text(
        family = base_family,
        colour = cks_colors$dark
      ),
      
      # Rubriker
      plot.title = element_text(
        face = "bold",
        size = rel(1.6),
        margin = margin(b = 8)
      ),
      
      plot.subtitle = element_text(
        colour = cks_colors$grey,
        margin = margin(b = 14)
      ),
      
      # Källor och anmärkningar
      plot.caption = element_text(
        size = rel(0.75),
        colour = cks_colors$grey,
        hjust = 1,
        margin = margin(t = 12)
      ),
      
      plot.caption.position = "plot",
      
      # Axelrubriker
      axis.title = element_text(
        size = rel(0.9)
      ),
      
      # Axelvärden
      axis.text = element_text(
        size = rel(0.9),
        colour = cks_colors$grey
      ),
      
      # Små ticks på x-axeln
      axis.ticks.x = element_line(
        colour = cks_colors$border,
        linewidth = 0.4
      ),
      
      axis.ticks.y = element_blank(),
      
      axis.ticks.length.x = grid::unit(3, "pt"),
      
      # Stödlinjer
      panel.grid.minor = element_blank(),
      
      panel.grid.major.x = if (grid_x) {
        element_line(
          colour = cks_colors$grid,
          linewidth = 0.3
        )
      } else {
        element_blank()
      },
      
      panel.grid.major.y = if (grid_y) {
        element_line(
          colour = cks_colors$grid,
          linewidth = 0.3
        )
      } else {
        element_blank()
      },
      
      # Ram runt diagramytan
      panel.border = element_rect(
        colour = cks_colors$border,
        fill = NA,
        linewidth = 0.5
      ),
      
      # Förklaring
      legend.position = "bottom",
      
      # Bakgrund
      panel.background = element_rect(
        fill = "white",
        colour = NA
      ),
      
      plot.background = element_rect(
        fill = "white",
        colour = NA
      ),
      
      # Marginaler
      plot.margin = margin(15, 20, 15, 15)
    )
}



# ------------------------------------------------------------
# CKS – Tema för kartor
# ------------------------------------------------------------

theme_cks_map <- function(base_size = 14,
                          base_family = "Barlow",
                          border = FALSE,
                          legend_position = "right") {
  
  theme_cks(
    base_size = base_size,
    base_family = base_family,
    grid_x = FALSE,
    grid_y = FALSE
  ) +
    theme(
      # Inga koordinataxlar
      axis.title = element_blank(),
      axis.text = element_blank(),
      axis.ticks = element_blank(),
      
      # Inga stödlinjer
      panel.grid = element_blank(),
      
      # Valfri ram
      panel.border = if (border) {
        element_rect(
          colour = cks_colors$border,
          fill = NA,
          linewidth = 0.5
        )
      } else {
        element_blank()
      },
      
      # Teckenförklaring
      legend.position = legend_position,
      
      # Vit bakgrund
      panel.background = element_rect(
        fill = "white",
        colour = NA
      )
    )
}

theme_cks_map <- function() {
  theme_cks(grid_x = FALSE, grid_y = FALSE) +
    theme(
      panel.background = element_blank(),
      panel.border = element_blank(),
      panel.grid = element_blank(),
      axis.text = element_blank(),
      axis.ticks = element_blank(),
      axis.ticks.x = element_blank(),
      axis.ticks.x.bottom = element_blank(),
      axis.ticks.length.x = grid::unit(0, "pt"),
      axis.title = element_blank(),
      axis.line = element_blank(),
      plot.background = element_rect(fill = "white", color = NA),
      plot.title.position = "plot",
      plot.caption.position = "plot",
      legend.position = "right"
    )
}
