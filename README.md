# R Test Solutions

This repository contains my qualification test solutions for the animint2 project for GSoC 2027.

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
