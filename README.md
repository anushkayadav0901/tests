# R Test Solutions

This repository contains source code and documentation for interactive Animint2 visualizations and a renderer test.

## Solutions

### 1. Easy Test Solution

#### Codeforces Problem DNA

An interactive visualization exploring Codeforces problem difficulty, algorithmic topics, topic co-occurrence and problem-solving statistics using animint2 in R.

- [Live visualization](https://anushkayadav0901.github.io/codeforces-problem-dna-viz/)
- [R source](https://github.com/anushkayadav0901/codeforces-problem-dna/blob/main/scripts/05_interactive.R)
- [Demo video](https://youtu.be/vq24zjjXdo8)
- [ggplot2 conflict demonstration](https://github.com/anushkayadav0901/codeforces-problem-dna/blob/main/examples/ggplot2_conflict.R)

With animint2 2025.10.17 and ggplot2 4.0.5, loading both produced a warning about `clickSelects` and an error that `call` must be a defused call. The visualization was compiled with `animint2dir()` and deployed through GitHub Pages.

### 2. Medium Test Solutions

#### Ratio Estimation in Sampling Surveys

- [Interactive visualization](https://anushkayadav0901.github.io/ratio-estimation-viz/)
- [R source](medium/ratio-estimation/sample_ratio.R)
- [Original animation](https://yihui.org/animation/example/sample-ratio/)

#### Systematic Sampling and Periodicity

An interactive visualization of how periodicity and population ordering affect systematic sampling using monthly temperature observations.

- [Live visualization](https://anushkayadav0901.github.io/systematic-sampling-viz/)
- [R source](medium/systematic-sampling/sample_system.R)
- [Original animation](https://yihui.org/animation/example/sample-system/)
- [Methodology and results](medium/systematic-sampling/README.md)

### 3. Medium-Hard Test Solution

#### Animint2 Gallery

- [Personal Gallery](https://anushkayadav0901.github.io/tests/)
- [Animation Ports Gallery](https://anushkayadav0901.github.io/tests/ports.html)
- [Gallery Source](medium-hard/gallery/index.Rmd)
- [Animation Ports Source](medium-hard/gallery/ports.Rmd)

### 4. Hard Test Solution

#### Ratio Estimation Renderer Test

A deterministic renderer test checks sample membership updates, estimator-line positions and the fixed population reference.

- [Pull request #363](https://github.com/animint/animint2/pull/363) (open, awaiting maintainer review)
- [Demo video](https://youtu.be/bYfYw9XztaM)
- [Test source](https://github.com/anushkayadav0901/animint2/blob/test-renderer-ratio-estimation/tests/testthat/test-renderer-ratio-estimation.R)

Local test result: 21 passed, 0 failed, 0 warnings.
