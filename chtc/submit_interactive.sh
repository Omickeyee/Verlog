#!/bin/bash

# Default to 2 GPUs if not provided
N_GPU=${1:-2}

echo "Submitting interactive job requesting $N_GPU GPUs..."
condor_submit -i verlog_interactive.sub n_gpu=$N_GPU 
