# Shared by every chart page: packages, data and the visual constants.

library(plotly)
library(DT)
library(crosstalk)

# The data. Every chart page reads this one file, so replacing the file (or
# pointing this line at another one) and re-rendering updates all the charts.
# The demo file has 142 countries x 12 years (1952-2007); see the README for
# its source and licence.
gm <- read.csv("data/demo-data.csv", stringsAsFactors = FALSE)
gm <- gm[order(gm$country, gm$year), ]
rownames(gm) <- NULL

# Colours. Categorical slots are used in this fixed order; the blue ramp is
# for magnitude (light = low, dark = high).
pal_cat <- c("#257de0", "#f47230", "#00b894", "#f2a600",
             "#ee7fac", "#008a17", "#6a4ce2", "#ec4647")
pal_seq <- c("#cce3fd", "#9dc8f7", "#6aabf1", "#338ced", "#2370cd", "#1757ac", "#0e3d7e")
ink      <- "#191919"
ink_soft <- "#666666"
grid_col <- "#e8e8e8"
no_data  <- "#efefef"
surface  <- "#ffffff"

font_stack <- 'system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif'

# Layout defaults every plotly chart starts from.
base_layout <- function(p, ...) {
  p |>
    layout(
      font = list(family = font_stack, size = 13, color = ink_soft),
      paper_bgcolor = surface,
      plot_bgcolor = surface,
      hoverlabel = list(bgcolor = surface, bordercolor = grid_col,
                        font = list(family = font_stack, size = 13, color = ink)),
      ...
    ) |>
    config(displayModeBar = FALSE, responsive = TRUE)
}

seq_colorscale <- lapply(seq_along(pal_seq), function(i) {
  list((i - 1) / (length(pal_seq) - 1), pal_seq[i])
})

# "Download CSV" button for a DT table. The table shows numbers with thousands
# separators; the file gets them as plain numbers.
csv_button <- function(filename) {
  plain_numbers <- DT::JS(
    "function(data) {",
    "  var text = String(data);",
    "  return /^-?[0-9,]+(\\.[0-9]+)?$/.test(text) ? text.replace(/,/g, '') : data;",
    "}"
  )
  list(list(
    extend = "csv", text = "Download CSV", filename = filename,
    exportOptions = list(format = list(body = plain_numbers))
  ))
}
