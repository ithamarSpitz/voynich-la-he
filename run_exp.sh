#!/bin/bash

# --- Configuration ---
src_lang=$1
tgt_lang=$2

min_count=3
dim=32
exp_id="run_all" # MUSE experiment ID

# --- Define Core File & Directory Paths ---

# Source data
SRC_TEXT_FILE="../${src_lang}.txt"
TGT_TEXT_FILE="../${tgt_lang}.txt"

# fastText model outputs
SRC_MODEL_BASE="../${src_lang}_model_${min_count}_${dim}"
TGT_MODEL_BASE="../${tgt_lang}_model_${min_count}_${dim}"
SRC_MODEL_VEC="${SRC_MODEL_BASE}.vec"
TGT_MODEL_VEC="${TGT_MODEL_BASE}.vec"

# MUSE experiment outputs
EXP_PATH_BASE="../${src_lang}_${tgt_lang}"
EXP_NAME="${min_count}_${dim}"
FULL_EXP_PATH="${EXP_PATH_BASE}/${EXP_NAME}/${exp_id}"
MUSE_MAPPING_FILE="${FULL_EXP_PATH}/best_tgt_index.txt"


# Python translation script
TRANSLATE_SCRIPT="translate.py"


# --- 1. Train fastText models ---
echo "Checking for fastText models..."
cd fastText-0.9.2

# Train source language model (if it doesn't exist)
if [ -f "${SRC_MODEL_VEC}" ]; then
    echo "Source model ${SRC_MODEL_VEC} already exists. Skipping training."
else
    echo "Training source model: ${src_lang}"
    ./fasttext skipgram -input ${SRC_TEXT_FILE} \
        -output ${SRC_MODEL_BASE} \
        -minCount ${min_count} \
        -verbose 10 \
        -epoch 500 \
        -dim ${dim}
fi

# Train target language model (if it doesn't exist)
if [ -f "${TGT_MODEL_VEC}" ]; then
    echo "Target model ${TGT_MODEL_VEC} already exists. Skipping training."
else
    echo "Training target model: ${tgt_lang}"
    ./fasttext skipgram -input ${TGT_TEXT_FILE} \
        -output ${TGT_MODEL_BASE} \
        -minCount ${min_count} \
        -verbose 10 \
        -epoch 500 \
        -dim ${dim}
fi


# --- 2. Run MUSE alignment ---
echo "Running MUSE alignment..."
cd MUSE

python unsupervised.py --src_lang ${src_lang} \
    --tgt_lang ${tgt_lang} \
    --src_emb ${SRC_MODEL_VEC} \
    --tgt_emb ${TGT_MODEL_VEC} \
    --n_refinement 0 \
    --cuda 0 \
    --emb_dim ${dim} \
    --dis_most_frequent 1000 \
    --epoch_size 1000 \
    --n_epochs 50 \
    --exp_path ${EXP_PATH_BASE} \
    --exp_name ${EXP_NAME} \
    --exp_id ${exp_id}


# --- 3. Run Python Translation Script ---
echo "Checking for MUSE mapping file..."
if [ -f "${MUSE_MAPPING_FILE}" ]; then
    echo "Mapping file found. Running translation script..."
    python ${TRANSLATE_SCRIPT} \
        --src_emb ${SRC_MODEL_VEC} \
        --tgt_emb ${TGT_MODEL_VEC} \
        --src_text ${SRC_TEXT_FILE} \
        --mapping_file ${MUSE_MAPPING_FILE} \
        --output_dir ${FULL_EXP_PATH} \
        --output_text_name "translated_${src_lang}_to_${tgt_lang}.txt" \
        --output_map_name "human_readable_map.txt"
else
    echo "Error: MUSE mapping file not found at ${MUSE_MAPPING_FILE}"
    echo "Skipping translation step."
fi

echo "Script finished."