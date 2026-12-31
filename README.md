# Animint2 gallery

Anushka Yadav

Open `index.html` in a browser after extracting the entire folder. Search by visualization title or contributor. The page lists personal projects separately from the [community ports](https://github.com/tdhock/animint/wiki/Ports-of-animation-examples). The table and search work offline. Thumbnails and external links need internet access.

## Build

Use R 4.2 or later with Pandoc (included with RStudio), rmarkdown, htmltools, xml2 and jsonlite. From the root of the tests repository, render the included snapshot with a temporary UTF-8 locale on Windows:

```r
old_locale <- Sys.getlocale("LC_CTYPE")
Sys.setlocale("LC_CTYPE", "English_United States.utf8")
tryCatch(
  rmarkdown::render("medium-hard/gallery/index.Rmd"),
  finally = Sys.setlocale("LC_CTYPE", old_locale)
)
```

To update the collection, check the personal project URLs in `projects.csv` and then run

```r
source("medium-hard/gallery/refresh.R", chdir = TRUE)
rmarkdown::render("medium-hard/gallery/index.Rmd")
```

Review changes to the CSV and repository list after refreshing. A network failure can change link status or temporarily exclude a personal project. The refresh script makes no Git changes beyond writing the two generated data files. Rendering recreates the HTML. Neither operation commits or publishes anything.

## How the collection works

* Each wiki row retains its title, contributor, original URL and source. Two contributors can illustrate the same concept. A personal project already listed on the wiki only appears under animation ports.
* `gallery.csv` is the input to the page. It keeps full paths to examples in nested folders. `repos.txt` lists distinct GitHub Pages repositories where the page and Animint metadata were found. A repository name alone cannot identify every nested example.
* The script checks the page for Animint and reads the plots and geoms in the adjacent plot.json. These are availability checks. Individual visualizations may still have runtime or data issues.
* Legacy bl.ocks.org links open the corresponding Gist archive. An unverified entry keeps its author and source. Check links manually before describing them as working. Images use the case-sensitive Capture.PNG convention. Missing previews fall back to text links.
* To publish using the [gallery manual](https://animint-manual-en.netlify.app/ch05/#gallery), put the gallery files together at the root of a dedicated gh-pages checkout of the tests repository. Confirm the existing Pages configuration and contents first. Keep the main branch source under medium-hard/gallery. This implementation uses a custom refresh script and a local render so that archiving, subfolders and publication remain separate.

## Credit

Each linked visualization belongs to its credited contributor. This gallery implementation was generated with ChatGPT for review. The [2027 qualification guidance](https://github.com/rstats-gsoc/gsoc2027/wiki/Animated-interactive-ggplots) asks applicants to avoid AI code generation. Check the guidance and any mentor instructions before using this work for qualification.
