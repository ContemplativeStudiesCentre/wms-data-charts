# World Meditation Survey charts

Interactive charts, maps and tables for the World Meditation Survey website. Each chart is a small web page built from R code with [Quarto](https://quarto.org). The pages are published with GitHub Pages and shown inside the WordPress site with an iframe.

The charts currently use demo data in place of the survey data (see [Demo data](#demo-data) below).

## What is in this folder

| File | What it is |
|---|---|
| `data/demo-data.csv` | The data. Every chart reads this file. |
| `_common.R` | Loads the data and sets the colours and fonts shared by all charts. |
| `life-expectancy.qmd` | One chart page: line chart, world map and table in tabs. |
| `gdp-life-expectancy.qmd` | One chart page: scatter chart with filters and a linked table. |
| `index.qmd` | A plain list of the chart pages. |
| `embed.css` | The look of the chart pages (title, tabs, tables). |
| `embed.html` | A small script that lets a chart tell WordPress how tall it is. |
| `_quarto.yml` | Settings for the whole project. |

## Setting up (once)

1. Install [R](https://cran.r-project.org) and [RStudio Desktop](https://posit.co/download/rstudio-desktop/). RStudio includes Quarto.
2. Install [Git](https://git-scm.com/downloads) and ask for access to this repository.
3. In RStudio: File → New Project → Version Control → Git, and paste this repository's address.
4. Install the R packages the charts use. In the RStudio console:

   ```r
   install.packages(c("plotly", "DT", "crosstalk", "knitr", "rmarkdown", "jsonlite"))
   ```

## Changing a chart

1. Open the project in RStudio (double-click `wms-data-charts.Rproj`).
2. Open the chart's `.qmd` file and edit it. The R code for each chart is in the grey blocks; the text around them is the title, subtitle and source line.
3. Click **Render** to see the result on your own computer. Nothing is published yet.

To change the data, replace the CSV file in `data/` (or change the file name in `_common.R`) and render again.

To add a chart, copy one of the chart `.qmd` files, give it a new name, and edit it. The new page's address is the file name with `.html` on the end.

## Publishing

When the charts look right on your computer:

1. Save your changes to GitHub: in RStudio's **Git** tab, tick the changed files, click **Commit**, write a short note about what changed, then click **Push**.
2. Publish the pages. In RStudio's **Terminal** tab:

   ```
   quarto publish gh-pages
   ```

The live charts update a minute or two later. The WordPress pages do not need touching: they show whatever is currently published.

## Putting a chart on a WordPress page

Add a Custom HTML block (or Elementor's HTML widget) and paste this, changing the file name and title for the chart you want:

```html
<iframe src="https://contemplativestudiescentre.github.io/wms-data-charts/life-expectancy.html"
        width="100%" height="790" style="border:0"
        loading="lazy" title="Life expectancy"></iframe>
```

`height` is in pixels; make it larger if the chart is cut off or gets its own scrollbar.

## Good to know

Everything a chart uses is downloaded by each visitor, and this repository is public. Do not put anything here that should not be public, including in the data file.

## Demo data

`data/demo-data.csv` is an excerpt of life expectancy, population and GDP per capita by country, 1952–2007, taken from the `gapminder` R package.

Based on free material from [GAPMINDER.ORG](https://www.gapminder.org), CC-BY LICENSE ([Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/)).

The charts carry the same credit in their source line. Remove the file and the credit when the survey data replaces it.
