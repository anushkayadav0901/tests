# R Test Solutions

This repository contains my qualification test solutions for the animint2 project.

## Solutions

### 1. Easy Test Solution

#### Codeforces Problem DNA

An interactive visualization exploring Codeforces problem difficulty, algorithmic topics, topic co-occurrence and problem-solving statistics using animint2 in R.

- [Live Visualization](https://anushkayadav0901.github.io/codeforces-problem-dna-viz/)
- [Source Code](https://github.com/anushkayadav0901/codeforces-problem-dna)
- [Demo Video](https://youtu.be/vq24zjjXdo8)

**Error demonstration:**

Loading animint2 alongside standard ggplot2 can cause function masking and conflicts.

With animint2 2025.10.17 and ggplot2 4.0.5, the following warning and error were observed:

    Warning: Ignoring unknown parameters: `clickSelects`
    Error: `call` must be a defused call, not `NULL`.

[Conflict demonstration source](https://github.com/anushkayadav0901/codeforces-problem-dna/blob/main/examples/ggplot2_conflict.R)

The visualization was compiled using animint2dir() and deployed through GitHub Pages.

Methodology, reproducibility, limitations and AI assistance acknowledgment are documented in the source repository.

## Medium Test Solutions

### Ratio Estimation in Sampling Surveys

Contributor: Anushka Yadav

- [Interactive visualization](https://anushkayadav0901.github.io/ratio-estimation-viz/)
- [Source code](medium/ratio-estimation/sample_ratio.R)
- [Original animation](https://yihui.org/animation/example/sample-ratio/)

### Systematic Sampling and Periodicity

Contributor: Anushka Yadav

An interactive visualization exploring how periodicity
and population ordering affect systematic sampling
using monthly temperature observations.

- [Source code](medium/systematic-sampling/sample_system.R)
- [Original animation](https://yihui.org/animation/example/sample-system/)
- [Methodology and results](medium/systematic-sampling/README.md)

## Hard Test Solution

### Ratio Estimation Renderer Test

Contributor: Anushka Yadav

A deterministic Animint2 renderer test checks the sample update and verifies both estimator-line positions and the fixed population reference.

- [Pull request](https://github.com/animint/animint2/pull/363) — open, awaiting maintainer review
- [Demonstration video](https://youtu.be/bYfYw9XztaM)
- [Source code](https://github.com/anushkayadav0901/animint2/blob/test-renderer-ratio-estimation/tests/testthat/test-renderer-ratio-estimation.R)

Local test result: 21 passed, 0 failed, 0 warnings. AI assistance was used during development; qualification eligibility has not been confirmed.
