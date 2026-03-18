#!/bin/bash
source .env

# make directory to store results and logs
results_dir=results/${1:-default}
log_dir=logs/${1:-default}
mkdir -p ${results_dir}
mkdir -p ${log_dir}

condor_submit job.sub \
  results_dir=${results_dir} \
  log_dir=${log_dir} \
  num_jobs=${2:-1} \
  chtc_user=${CHTC_USER}
