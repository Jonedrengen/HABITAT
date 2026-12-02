#yardstick used for metrics
# main site: https://yardstick.tidymodels.org/
# functions: https://yardstick.tidymodels.org/reference/ 

matrix_to_truth_factor <- function(class_matrix) {
  truth <- class_matrix |>
    as.matrix() |>
    max.col(ties.method = "first") |>
    factor(levels = seq_len(ncol(class_matrix)),
           labels = colnames(class_matrix))
  return(truth)
}


#input: vectors of predictions and truths
#output: integer accuracy score
compute_accuracy <- function(pred, true) {
  acc <- character()
  acc <- yardstick::accuracy_vec(truth = true, estimate = pred)
  sprintf("acc: %f\n", acc)
  return(acc)
}

#input: vectors of truths and preds
#output: f1 score
f1 <- function(true_source_vect, pred_source_vect) {
  #inverse of brier
  f1_score <- yardstick::f_meas_vec(truth = true_source_vect, estimate = pred_source_vect)
  return(f1_score)
}

brier <- function(true, pred) {
  brier_score <- yardstick::brier_class_vec(truth = true,
                                            estimate = pred)
  return(brier_score)
}

#TODO: make a confusion matrix?
confusion_matrix <- function(true, pred) {
  data <- data.frame(truth = true, estimate = matrix_to_truth_factor(pred))
  cm <- yardstick::conf_mat(data, truth = truth, estimate = estimate)
  return(cm)
}


# accuracy
# 1. accuracy for human vs animal
# 2. accuracy for specific classes


#wrapper for metrics
generate_paper_metrics <- function(input_data, pred_scores_raw, config, temp_dir = NULL) {
  # this function takes in class input and prediction scores, to compute metrics
  class_column_names <- names(input_data)[startsWith(names(input_data), config$DATA_META$class_column_prefix)]
  test_data_indices <- which(input_data[[config$DATA_META$training_column_name]] == 0)
  train_data_indices <- which(input_data[[config$DATA_META$training_column_name]] == 1)

  truth <- matrix_to_truth_factor(input_data[test_data_indices, class_column_names])
  pred_matrix <- pred_scores_raw[, class_column_names, drop = FALSE]

  metrics <- list(brier = brier(truth, pred_matrix),
                  f1 = f1(truth, matrix_to_truth_factor(pred_matrix)),
                  accuracy = NA_real_,
                  confusion = NA_real_ ) #confusion_matrix(truth, matrix_to_truth_factor(pred_matrix)))

  return(metrics)
}

