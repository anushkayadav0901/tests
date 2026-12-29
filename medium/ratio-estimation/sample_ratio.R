library(animint2)

set.seed(42)

n <- 50
sample_size <- 10
n_iter <- 30

# participant counts for 50 hypothetical events
participants <- sample(20:150, n, replace = TRUE)

# expenses are measured in thousands of rupees
expense_strong <- 0.4 * participants + runif(n, -5, 5)
expense_weak <- runif(n, 15, 65)

# same participant counts, different expense relationships
population <- rbind(
  data.frame(
    event_id = seq_len(n),
    participants = participants,
    expense = expense_strong,
    scenario = "Strong relationship"
  ),
  data.frame(
    event_id = seq_len(n),
    participants = participants,
    expense = expense_weak,
    scenario = "Weak relationship"
  )
)

scenarios <- unique(population$scenario)

sample_list <- list()
estimate_list <- list()

# use the same sample ids in both scenarios
for (i in seq_len(n_iter)) {

  ids <- sample(seq_len(n), sample_size, replace = FALSE)

  for (s in scenarios) {

    pop <- population[population$scenario == s, ]
    selected <- pop[match(ids, pop$event_id), ]

    selected$iteration <- i

    x_mean <- mean(selected$participants)
    y_mean <- mean(selected$expense)

    population_x <- mean(pop$participants)
    true_mean <- mean(pop$expense)

    if (x_mean == 0) {
      stop("Sample mean of participants cannot be zero")
    }

    ratio <- y_mean / x_mean
    ratio_estimate <- population_x * ratio

    sample_list[[length(sample_list) + 1]] <- selected

    estimate_list[[length(estimate_list) + 1]] <- data.frame(
      scenario = s,
      iteration = i,
      sample_x = x_mean,
      simple = y_mean,
      ratio = ratio_estimate,
      true_mean = true_mean,
      simple_error = abs(y_mean - true_mean),
      ratio_error = abs(ratio_estimate - true_mean)
    )
  }
}

samples <- do.call(rbind, sample_list)
estimates <- do.call(rbind, estimate_list)

# true population means
references <- aggregate(
  cbind(participants, expense) ~ scenario,
  data = population,
  FUN = mean
)

# use a data column for the shared animint color legend
references$measure <- "Population mean"
simple_estimates <- transform(estimates, measure = "Simple mean")
ratio_estimates <- transform(estimates, measure = "Ratio estimate")

# basic checks
stopifnot(nrow(population) == 2 * n)
stopifnot(nrow(samples) == 2 * n_iter * sample_size)
stopifnot(nrow(estimates) == 2 * n_iter)

stopifnot(
  all(table(samples$scenario, samples$iteration) == sample_size)
)

stopifnot(
  !anyDuplicated(
    samples[c("scenario", "iteration", "event_id")]
  )
)

# compare average errors across iterations
error_summary <- aggregate(
  cbind(simple_error, ratio_error) ~ scenario,
  data = estimates,
  FUN = mean
)

print(error_summary)

# check the generated data
head(population)
head(samples)
head(estimates)

population_plot <- ggplot() +

  # show the entire population for the selected scenario
  geom_point(
    data = population,
    aes(participants, expense),
    showSelected = "scenario",
    colour = "grey65",
    size = 3
  ) +

  # highlight observations selected in this iteration
  geom_point(
    data = samples,
    aes(participants, expense),
    showSelected = c("scenario", "iteration"),
    colour = "firebrick",
    size = 4
  ) +

  # population mean expense
  geom_hline(
    data = references,
    aes(yintercept = expense, colour = measure),
    showSelected = "scenario",
    linetype = "dashed"
  ) +

  # population mean participant count
  geom_vline(
    data = references,
    aes(xintercept = participants),
    showSelected = "scenario",
    colour = "grey40",
    linetype = "dotted"
  ) +

  # simple sample mean
  geom_hline(
    data = simple_estimates,
    aes(yintercept = simple, colour = measure),
    showSelected = c("scenario", "iteration"),
    linewidth = 0.5
  ) +

  # ratio adjusted estimate
  geom_hline(
    data = ratio_estimates,
    aes(yintercept = ratio, colour = measure),
    showSelected = c("scenario", "iteration"),
    linewidth = 0.5
  ) +

  labs(
    title = "Population and selected sample",
    x = "Number of participants",
    y = "Event expense (thousand INR)"
  ) +

  scale_colour_manual(
    name = NULL,
    values = c("Population mean" = "black", "Simple mean" = "darkorange",
               "Ratio estimate" = "steelblue")
  ) +
  theme_bw() +
  theme(legend.position = "bottom")

estimate_plot <- ggplot() +

  # simple estimates across all iterations
  geom_line(
    data = simple_estimates,
    aes(iteration, simple, group = scenario, colour = measure),
    showSelected = "scenario",
    linewidth = 0.5
  ) +

  geom_point(
    data = simple_estimates,
    aes(iteration, simple, colour = measure),
    showSelected = "scenario",
    clickSelects = "iteration",
    size = 3
  ) +

  # ratio estimates across all iterations
  geom_line(
    data = ratio_estimates,
    aes(iteration, ratio, group = scenario, colour = measure),
    showSelected = "scenario",
    linewidth = 0.5
  ) +

  geom_point(
    data = ratio_estimates,
    aes(iteration, ratio, colour = measure),
    showSelected = "scenario",
    clickSelects = "iteration",
    size = 3
  ) +

  # true population mean
  geom_hline(
    data = references,
    aes(yintercept = expense, colour = measure),
    showSelected = "scenario",
    linetype = "dashed"
  ) +

  # indicate the currently selected iteration
  geom_vline(
    data = estimates,
    aes(xintercept = iteration),
    showSelected = c("scenario", "iteration"),
    colour = "grey40",
    linetype = "dotted"
  ) +

  labs(
    title = "Comparison of estimators",
    x = "Sampling iteration",
    y = "Estimated mean expense (thousand INR)"
  ) +

  scale_colour_manual(
    name = NULL,
    values = c("Population mean" = "black", "Simple mean" = "darkorange",
               "Ratio estimate" = "steelblue")
  ) +
  theme_bw() +
  theme(legend.position = "bottom")

viz <- animint(
  population = population_plot,
  estimates = estimate_plot,

  title = "Ratio Estimation in Sampling Surveys",
  source = "https://github.com/anushkayadav0901/tests/blob/main/medium/ratio-estimation/sample_ratio.R",

  time = list(
    variable = "iteration",
    ms = 1200
  ),

  first = list(
    iteration = 1,
    scenario = "Strong relationship"
  ),

  selector.types = list(
    iteration = "single",
    scenario = "single"
  )
)

viz
