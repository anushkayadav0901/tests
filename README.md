# R Test Solutions

This repository contains my qualification test solutions for the animint2 project.

Each solution is implemented in R, with interactive visualizations hosted on GitHub Pages.

---

## Solutions

### 1. Easy Test Solution
- **Codeforces Problem DNA**: [Live Visualization](https://anushkayadav0901.github.io/codeforces-problem-dna-viz/)
- **Source Code**: [codeforces-problem-dna/main.R](https://github.com/anushkayadav0901/codeforces-problem-dna)
- **Demo Video**: [Demo Video](https://youtu.be/vq24zjjXdo8)
- **Conflict Source**: [examples/ggplot2_conflict.R](https://github.com/anushkayadav0901/codeforces-problem-dna/blob/main/examples/ggplot2_conflict.R)
- An error that I saw when `animint2` (2025.10.17) is loaded alongside standard `ggplot2` (4.0.5): function masking and conflicts occurred, compiled via `animint2dir()` and deployed on GitHub Pages.
  `Warning: Ignoring unknown parameters: clickSelects`
  `Error: call must be a defused call, not NULL.`

### 2. Medium Test Solutions
- **Ratio Estimation in Sampling Surveys**: [Interactive Visualization](https://anushkayadav0901.github.io/ratio-estimation-viz/)
- **Source Code**: [medium/ratio-estimation/sample_ratio.R](medium/ratio-estimation/sample_ratio.R)
- **Original Animation**: [sample-ratio](https://yihui.org/animation/example/sample-ratio/)

---

- **Systematic Sampling and Periodicity**: [Methodology and Results](medium/systematic-sampling/README.md)
- **Source Code**: [medium/systematic-sampling/sample_system.R](medium/systematic-sampling/sample_system.R)
- **Original Animation**: [sample-system](https://yihui.org/animation/example/sample-system/)

---

### 3. Hard Test Solution
- **PR Link**: [animint2#363](https://github.com/animint/animint2/pull/363) (open, awaiting maintainer review)
- **Video Link**: [Demo Video](https://youtu.be/bYfYw9XztaM)
- **Source Code**: [test-renderer-ratio-estimation.R](https://github.com/anushkayadav0901/animint2/blob/test-renderer-ratio-estimation/tests/testthat/test-renderer-ratio-estimation.R)
- Local test result: 21 passed, 0 failed, 0 warnings (deterministic renderer test verifying sample updates, estimator-line positions, and fixed population reference).
