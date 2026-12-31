# Run from the gallery directory. Only gallery.csv and repos.txt are generated.
refresh <- function() {
  old_locale <- Sys.getlocale("LC_CTYPE")
  utf8_locale <- if (.Platform$OS.type == "windows") {
    "English_United States.utf8"
  } else {
    "C.UTF-8"
  }
  if (is.na(Sys.setlocale("LC_CTYPE", utf8_locale)))
    stop("Could not set a UTF-8 locale for the gallery refresh.")
  on.exit(Sys.setlocale("LC_CTYPE", old_locale), add = TRUE)

  wiki <- "https://github.com/tdhock/animint/wiki/Ports-of-animation-examples"
  temp <- tempfile("gallery-")
  dir.create(temp)
  on.exit(unlink(temp, recursive = TRUE), add = TRUE)
  path <- file.path(temp, "wiki.html")
  download.file(wiki, path, mode = "wb", quiet = TRUE)
  doc <- xml2::read_html(path, encoding = "UTF-8")
  rows <- xml2::xml_find_all(doc, "//table[.//th[normalize-space()='Animint']]//tr[td]")
  if (!length(rows)) stop("Ports table missing. Keeping the previous snapshot.")
  field <- function(i, link = FALSE) {
    cell <- xml2::xml_find_first(rows, paste0("./td[", i, "]"))
    if (!link) return(trimws(xml2::xml_text(cell)))
    href <- xml2::xml_attr(xml2::xml_find_first(cell, ".//a"), "href")
    ifelse(is.na(href), "", xml2::url_absolute(href, wiki))
  }
  ports <- data.frame(title = field(1), author = field(2), page = field(1, TRUE),
                      source = field(3, TRUE), original = field(4, TRUE))
  stopifnot(all(nzchar(ports$title)), all(grepl("^https?://", ports$page)))
  ports$wiki_page <- ports$page

  corrections <- data.frame(
    title = c("Buffon’s Needle Simulation", "The Law of Large Numbers",
              "Brownian Motion in a Circle"),
    author = c("Aakriti Kushwaha", "J. Chen", "Prateek Kalwar"),
    page = c("https://aakritixyz.github.io/buffon-needle-test/",
             "https://ampurr.github.io/gsoc-test/exam/funllnshowdefault/",
             "https://prateek-kalwar-95.github.io/brownian-motion/"),
    source = c("https://github.com/aakritixyz/buffon-needle-test/blob/main/buffon-needle-animint.R",
               "https://github.com/ampurr/gsoc-test/blob/main/informal_testing/fn_lln.R",
               "https://github.com/prateek-kalwar-95/r/blob/main/brownian-motion.R"),
    stringsAsFactors = FALSE
  )
  correction_key <- paste(corrections$title, corrections$author, sep = "\r")
  port_key <- paste(ports$title, ports$author, sep = "\r")
  correction_rows <- match(correction_key, port_key)
  if (anyNA(correction_rows))
    stop("A community link correction no longer matches its wiki entry.")
  ports$page[correction_rows] <- corrections$page
  ports$source[correction_rows] <- corrections$source

  if (file.exists("gallery.csv")) {
    old <- read.csv("gallery.csv", fileEncoding = "UTF-8")
    if (sum(old$section == "Community") > nrow(ports))
      stop("Wiki has fewer entries. Review the changes before replacing gallery.csv.")
  }
  mine <- read.csv("projects.csv", fileEncoding = "UTF-8", colClasses = "character")
  mine$wiki_page <- ""
  key <- function(x) tolower(sub("/(index[.]html)?$", "", x))
  mine <- mine[!key(mine$page) %in% key(ports$page), ]
  data <- rbind(ports, mine)
  data$section <- ifelse(seq_len(nrow(data)) <= nrow(ports), "Community", "Personal")
  data$status <- "Unchecked"
  data$preview <- data$repo <- ""
  data$target <- data$page
  archive <- grepl("^https?://bl[.]ocks[.]org/[^/]+/raw/[[:xdigit:]]+/?$", data$page)
  data$target[archive] <- sub("^https?://bl[.]ocks[.]org/([^/]+)/raw/([[:xdigit:]]+)/?$",
                              "https://gist.github.com/\\1/\\2", data$page[archive])
  data$status[archive] <- "Gist archive"

  # Preserve project subdirectories even when several examples share one repo.
  pattern <- "^https://([a-zA-Z0-9-]+)[.]github[.]io/([A-Za-z0-9_.-]+)(/.*)?$"
  pos <- which(grepl(pattern, data$page))
  if (!length(pos)) stop("No Pages projects found.")
  urls <- data$page[pos]
  data$repo[pos] <- sub(pattern, "\\1/\\2", urls)
  base <- paste0(sub("/?([^/]+[.]html)?$", "", urls), "/")
  batch <- function(urls, name) {
    paths <- file.path(temp, paste0(seq_along(urls), "-", name))
    try(suppressWarnings(download.file(urls, paths, method = "libcurl",
                                       mode = "wb", quiet = TRUE)), silent = TRUE)
    paths
  }
  pages <- batch(urls, "index")
  plots <- batch(paste0(base, "plot.json"), "metadata")
  images <- batch(paste0(base, "Capture.PNG"), "preview")
  has_page <- function(file) {
    if (!file.exists(file)) return(FALSE)
    any(grepl("animint", readLines(file, warn = FALSE), ignore.case = TRUE))
  }
  has_plot <- function(file) tryCatch({
    if (!file.exists(file)) return(FALSE)
    info <- jsonlite::read_json(file)
    length(info$plots) > 0L && length(info$geoms) > 0L
  }, error = function(e) FALSE)
  has_png <- function(file) {
    file.exists(file) && identical(readBin(file, "raw", 8L),
                                   as.raw(c(137,80,78,71,13,10,26,10)))
  }
  ok <- vapply(pages, has_page, logical(1)) & vapply(plots, has_plot, logical(1))
  if (!any(ok)) stop("No verified metadata. Keeping the previous snapshot.")
  data$status[pos] <- ifelse(ok, "Metadata found", "Check link")
  data$preview[pos] <- ifelse(ok & vapply(images, has_png, logical(1)),
                              paste0(base, "Capture.PNG"), "")
  pending <- data$section == "Personal" & data$status != "Metadata found"
  if (any(pending)) message("Pending verification: ", paste(data$title[pending], collapse = ", "))
  data <- data[!pending, ]
  write.csv(data, "gallery.csv", row.names = FALSE, fileEncoding = "UTF-8")
  writeLines(unique(data$repo[data$status == "Metadata found"]), "repos.txt")
  print(table(data$section, data$status))
}
refresh()
