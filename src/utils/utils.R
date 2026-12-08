# general utils
get_prefixed_columns <- function(df, prefix, training_column = NULL, which = "all") {
  columns <- startsWith(colnames(df), prefix)
  
  if (which %in% c("training", "test") && is.null(training_column)) {
    stop("A training column is required")
  }

  rows <- switch(
    which,
    all = rep(TRUE, nrow(df)),
    training = df[, training_column] %in% 1,
    test = df[, training_column] %in% 0,
    stop("Unknown option: ", which)
  )

  return(df[rows, columns, drop = FALSE])
}
