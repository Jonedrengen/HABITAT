#!/usr/bin/env bash
#SBATCH --job-name=blcm_tests
#SBATCH --time=12:00:00
#SBATCH --mem=16G
#SBATCH --cpus-per-task=4
#SBATCH --output=slurm_logs/%x_%j.out


#set source dir to run tests
source_dir=/Users/B328695/Desktop/HABITAT/LCA_v1


data=$source_dir/data
config_file=/Users/B328695/Desktop/HABITAT/LCA_v1/data/synthetic_test_data/test_config.yml
output_dir=$source_dir/test_output


source "$source_dir/tests/tests.sh"

run_test() {
    test="$1"
    test_name="$2"

    "$test"
}

###################
#### run tests ####
###################

while getopts "r:a:" opt; do
  case $opt in
    r) remove="${OPTARG:-F}" ;;
    a) amount="${OPTARG:-1}" ;;
    *) echo "Invalid option: -$OPTARG" ;;
  esac
done

if [ "$remove" = "T" ]; then
    rm -rf "$output_dir"
fi

if [[ "$amount" -eq 1 ]]; then
    run_test test_fold_1_small "fold_1_small"
    exit 0
fi

# run 5 small folds

run_test test_fold_1_small "fold_1_small"
run_test test_fold_2_small "fold_2_small"
run_test test_fold_3_small "fold_3_small"
run_test test_fold_4_small "fold_4_small"
run_test test_fold_5_small "fold_5_small"