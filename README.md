# CCMarkerRatio

CCMarkerRatio is an R package for calculating marker ratio-based cell-type enrichment scores from gene expression data and predefined marker gene sets.

The package provides two main functions:

- `MarkerParse()`: converts a gene-cell marker table into a binary gene-by-cell marker matrix.
- `MarkerRatio()`: calculates marker enrichment scores and pairwise differential marker scores from a gene expression matrix.

This package was developed to support marker-based evaluation of cell-type-associated transcriptional programs in bulk expression profiles.

## Installation

You can install CCMarkerRatio from GitHub:

```r
install.packages("remotes")
remotes::install_github("JRLi/CCMarkerRatio")
```

## Basic usage

```r
library(CCMarkerRatio)

data(MarkerList)

names(MarkerList)

reg <- MarkerParse(MarkerList[["Panglao_Imm"]])

res <- MarkerRatio(
  data = expr,
  reg = reg,
  myoutf = "output.txt",
  perm = 1000,
  median.norm = TRUE,
  min.num = 10,
  full.background = FALSE
)

names(res)
```

## Input format

The expression matrix should have genes as rows and samples as columns.

```r
dim(expr)
head(rownames(expr))
head(colnames(expr))
```

The marker table should contain at least two columns. The first column is used as gene symbols, and the second column is used as cell type or marker set names.

Example:

```text
gene    cell
CD3D    T cells
CD79A   B cells
NKG7    NK cells
```

`MarkerParse()` converts this marker table into a binary gene-by-cell matrix.

```r
reg <- MarkerParse(marker_df)
```

## Built-in marker lists

CCMarkerRatio includes several built-in marker resources:

```r
data(MarkerList)
names(MarkerList)
```

Current marker resources include:

```text
Imm
NeuronA
NeuronB
Panglao_Imm
Panglao_Brain
```

Each element of `MarkerList` is a data frame with at least two columns:

```r
head(MarkerList[["Panglao_Imm"]])
```

## Output

`MarkerRatio()` returns a list with two elements:

```r
res$score
res$dif.score
```

- `score`: marker enrichment scores for each marker set.
- `dif.score`: pairwise differential marker scores between marker sets.

If `myoutf` is not `NULL`, the combined score matrix is also written to a tab-delimited output file.

## Citation

If you use CCMarkerRatio, please cite the associated manuscript and the archived software release.

## Availability

The package is available at:

https://github.com/JRLi/CCMarkerRatio
