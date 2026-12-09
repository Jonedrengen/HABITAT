#!/usr/bin/env bash

test_fold_1_small() {
    echo
    echo "Running fold_1_small"
    Rscript "$source_dir/src/run_bayesian.R" \
        -i "$data/synthetic_test_data/5_fold_cvs/fold_1_small.csv" \
        -o "$output_dir/fold_1_small_output/" \
        -c "$config_file"
    echo
}

test_fold_2_small() {
    echo
    echo "Running fold_2_small"
    Rscript "$source_dir/src/run_bayesian.R" \
        -i "$data/synthetic_test_data/5_fold_cvs/fold_2_small.csv" \
        -o "$output_dir/fold_2_small_output/" \
        -c "$config_file"
    echo
}

test_fold_3_small() {
    echo
    echo "Running fold_3_small"
    Rscript "$source_dir/src/run_bayesian.R" \
        -i "$data/synthetic_test_data/5_fold_cvs/fold_3_small.csv" \
        -o "$output_dir/fold_3_small_output/" \
        -c "$config_file"
}

test_fold_4_small() {
    echo
    echo "Running fold_4_small"
    Rscript "$source_dir/src/run_bayesian.R" \
        -i "$data/synthetic_test_data/5_fold_cvs/fold_4_small.csv" \
        -o "$output_dir/fold_4_small_output/" \
        -c "$config_file"
    echo
}

test_fold_5_small() {
    echo
    echo "Running fold_5_small"
    Rscript "$source_dir/src/run_bayesian.R" \
        -i "$data/synthetic_test_data/5_fold_cvs/fold_5_small.csv" \
        -o "$output_dir/fold_5_small_output/" \
        -c "$config_file"
    echo
}