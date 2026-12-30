library(animint2)

# Interactive adaptation of Yihui Xie's animation::sample.system()
# https://yihui.org/animation/example/sample-system/

z <- datasets::nottem
k <- frequency(z)

calendar <- data.frame(
  year = floor(as.numeric(time(z))),
  month = as.integer(cycle(z)),
  temp = as.numeric(z)
)

calendar$tip <- with(calendar, sprintf(
  "%s %d: %.1f F", month.abb[month], year, temp
))

truth <- mean(calendar$temp)

# Each start selects one position in every block of 12 months.
ordered <- transform(calendar, start = month)

set.seed(2027)

mixed <- calendar
mixed$start <- unlist(
  lapply(unique(calendar$year), function(y) sample.int(k))
)

sample_means <- function(d) {
  stopifnot(all(table(d$year, d$start) == 1L))

  m <- aggregate(temp ~ start, d, mean)

  stopifnot(
    all(m$start == seq_len(k)),
    isTRUE(all.equal(mean(m$temp), truth))
  )

  m$temp
}

results <- data.frame(
  start = seq_len(k),
  calendar = sample_means(ordered),
  shuffled = sample_means(mixed)
)

results$tip <- with(results, sprintf(
  "Start %d | Calendar %.2f F | Shuffled %.2f F",
  start, calendar, shuffled
))

orange <- "#B84B1C"
teal <- "#00796F"

sample_plot <- function(d, title, colour, estimates) {

  labels <- data.frame(
    start = seq_len(k),
    label = sprintf("Mean %.2f F", estimates)
  )

  ggplot() +
    geom_point(
      data = d,
      aes(month, year),
      colour = "#CCD4DE",
      size = 2.8
    ) +
    geom_point(
      data = d,
      aes(month, year, key = year, tooltip = tip),
      showSelected = "start",
      colour = colour,
      size = 5
    ) +
    geom_text(
      data = labels,
      aes(x = 6.5, y = 1941, label = label),
      showSelected = "start",
      colour = colour,
      size = 16
    ) +
    scale_x_continuous(
      breaks = 1:12,
      labels = ifelse(1:12 %% 2 == 1, month.abb, "")
    ) +
    scale_y_continuous(
      breaks = seq(1920, 1939, 3)
    ) +
    labs(
      title = title,
      x = "Calendar month",
      y = "Year"
    ) +
    theme_bw() +
    theme_animint(width = 365, height = 390)
}

comparison <- ggplot(results, aes(x = start)) +
  geom_hline(
    yintercept = truth,
    linetype = "dashed"
  ) +
  geom_vline(
    aes(xintercept = start),
    showSelected = "start",
    colour = "#9BA7B4"
  ) +
  geom_point(
    aes(y = calendar, tooltip = tip),
    clickSelects = "start",
    colour = orange,
    size = 5
  ) +
  geom_point(
    aes(y = shuffled, tooltip = tip),
    clickSelects = "start",
    colour = teal,
    size = 5
  ) +
  scale_x_continuous(breaks = 1:12) +
  labs(
    title = "Click a mean to select a start",
    x = sprintf(
      "Start position (dashed line = %.2f F)",
      truth
    ),
    y = "Sample mean (F)"
  ) +
  theme_bw() +
  theme_animint(width = 420, height = 390)

viz <- animint(
  title = "Systematic Sampling and Periodicity in Monthly Temperatures",

  source = paste0(
    "https://github.com/anushkayadav0901/tests/",
    "blob/main/medium/systematic-sampling/sample_system.R"
  ),

  chronological = sample_plot(
    ordered,
    "Calendar order",
    orange,
    results$calendar
  ),

  shuffled = sample_plot(
    mixed,
    "Shuffled within each year",
    teal,
    results$shuffled
  ),

  comparison = comparison,

  first = list(start = 1),
  selector.types = list(start = "single"),
  time = list(variable = "start", ms = 2500)
)
