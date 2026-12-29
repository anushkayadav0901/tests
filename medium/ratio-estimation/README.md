# Ratio Estimation in Sampling Surveys

Contributor: Anushka Yadav

[Interactive visualization](https://anushkayadav0901.github.io/ratio-estimation-viz/)

This Animint2 visualization illustrates ratio estimation using the
[`animation::sample.ratio()` example](https://yihui.org/animation/example/sample-ratio/).
The [original function](https://github.com/yihui/animation/blob/master/R/sample.ratio.R)
provides the statistical reference.

Each scenario has 50 fixed synthetic events. The strong scenario relates expense
to participant count, while the weak scenario generates expense independently.
The same 10 distinct event IDs are sampled without replacement in both scenarios
at each of 30 iterations. The simulation uses a fixed seed.

The simple estimate is the sample mean expense. The ratio estimate is the
population mean participant count multiplied by the sample mean expense divided
by the sample mean participant count. The black dashed line shows the true
population mean expense. Ratio estimation can help when the auxiliary variable
is informative, but it need not improve accuracy.

## Run locally

With R, Animint2 and servr installed, run from the repository root in a fresh
R session.

```r
source("medium/ratio-estimation/sample_ratio.R")
preview <- tempfile("ratio-preview-")
animint2dir(viz, out.dir = preview, open.browser = FALSE)
servr::httd(dir = preview, browser = TRUE)
```

Choose a scenario in the selection menu. Click an estimate point to select its
iteration, or show the animation controls to play and pause. Red points mark the
sample in the population plot. The orange and blue lines show the simple and
ratio estimates, respectively.

## Notes

The scenarios are synthetic and share participant counts and sampled IDs.
The printed errors are absolute errors for this fixed simulation, not a
general performance guarantee. The supplied reference implementation was
reviewed and locally checked with AI assistance, which also helped document
and adjust the Animint2 color legend.
