#' Convert gene-cell marker table to binary marker matrix
#'
#' @param x A dataframe or matrix. The first column should be gene symbols, and the second column should be cell type names.
#'
#' @return A binary matrix with genes as rows and cell types as columns.
#' @export
MarkerParse <- function(x) {

  if (!is.data.frame(x) && !is.matrix(x)) {
    stop("Input must be a dataframe or matrix.")
  }

  if (ncol(x) < 2) {
    stop("Input must have at least two columns: gene and cell.")
  }

  gene <- as.character(x[, 1])
  cell <- as.character(x[, 2])

  keep <- !is.na(gene) & !is.na(cell) & gene != "" & cell != ""
  gene <- gene[keep]
  cell <- cell[keep]

  genes <- unique(gene)
  cells <- unique(cell)

  reg <- matrix(
    0,
    nrow = length(genes),
    ncol = length(cells),
    dimnames = list(genes, cells)
  )

  reg[cbind(gene, cell)] <- 1

  return(reg)
}
