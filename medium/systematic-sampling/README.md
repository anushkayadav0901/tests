# Systematic Sampling and Periodicity

An interactive adaptation of `sample.system()` from the
animation package using animint2.

The visualization explores how the ordering of observations
affects the precision of systematic sampling.

[Source code](sample_system.R) |
[Original animation](https://yihui.org/animation/example/sample-system/)

## Data

The visualization uses `nottem`, a dataset included in R
containing monthly average temperatures at Nottingham Castle
from 1920 to 1939.

The population consists of 240 observations, with 20
observations selected at a sampling interval of 12.

## Visualization

Three linked plots compare systematic samples drawn from
two arrangements of the same population.

- Calendar order retains the original chronological ordering.
- Shuffled order randomly rearranges months within each year.
- The comparison plot displays sample means across all
  twelve possible starting positions.

Click a point in the comparison plot to change the starting
position. Use the animation controls to cycle through the
possible samples.

## Results

The population mean is approximately 49.04°F.

| Ordering | RMSE (°F) |
|----------|-----------|
| Calendar | 8.252 |
| Shuffled within each year | 1.691 |

The sampling interval coincides with the annual temperature
cycle. Consequently, chronological sampling selects the
same calendar month each year.

Both arrangements recover the population mean when averaged
over all possible starts. The difference lies in the
variability of their estimates.

The results describe this dataset and the fixed shuffle
generated using `set.seed(2027)`.

## Reproducing the visualization

Run from the repository root.

```r
source("medium/systematic-sampling/sample_system.R")

animint2dir(
  viz,
  out.dir = "systematic-sampling-viz",
  open.browser = FALSE
)

servr::httd(
  dir = "systematic-sampling-viz",
  browser = TRUE
)
```

## References

- [Systematic sampling in the animation package](https://yihui.org/animation/example/sample-system/)
- [Nottingham temperature dataset](https://stat.ethz.ch/R-manual/R-patched/library/datasets/html/nottem.html)
- [animint2](https://github.com/animint/animint2)

## Contributor

Anushka Yadav

The implementation was developed with AI assistance and
verified through statistical and browser-based checks.
