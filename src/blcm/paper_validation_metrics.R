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

#wrapper for metrics
generate_metrics <- function(truth, probabilities, config, temp_dir = NULL) {
  # this function takes in class input and prediction scores, to compute metrics

  tryCatch({
    print("factoring truth_matrix, making pred_matrix leveled with truth_matrix_headers, getting predicted class and factoring predicted class")
    truth_matrix <- matrix_to_truth_factor(truth)
    prediction_matrix <- as.matrix(probabilities[, levels(truth_matrix)])
    predicted_class <- colnames(prediction_matrix)[max.col(prediction_matrix, ties.method = "first")]
    predicted_class_factored <- factor(predicted_class, levels = levels(truth_matrix))
  }, error = function(e) {
    warning("[WARNING] setting up metrics failed: ", conditionMessage(e))
  })

  brier <- yardstick::brier_class_vec(truth_matrix, prediction_matrix)
  print("brier. Lower is better, meaning it generally gives a higher probability to true classes")
  print(sprintf("brier: %f", brier))

  accuracy <- yardstick::accuracy_vec(truth_matrix, predicted_class_factored)
  print("[WARNING] accuracy calculation as; if highest predicted class matches the sourced class, it predicts correctly")
  print("this might be rough, as f.x. the 'human' class is split into human_cl1 and human_cl2")
  print(sprintf("accuracy by class: %f", accuracy))

  f1 <- yardstick::f_meas_vec(truth_matrix, predicted_class_factored)
  print("f1 score, higher is better. precision/recall. human example; ")
  print("precision = human_pred/human_true, recall = human_input/human_pred)")
  print(sprintf("f1: %f", f1))

  
  return(NULL)
}

