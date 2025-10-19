# Voynich-LA-HE Project

## Overview
This project aims to analyze and align word embeddings across Hebrew, Latin, and Voynich texts using state-of-the-art multilingual embedding techniques. It leverages the MUSE library for supervised and unsupervised alignment, fastText for word embedding training, and FAISS for efficient nearest neighbor search. The goal is to explore linguistic relationships and perform translation or mapping between these languages and the Voynich manuscript.

## Project Structure
- **heb/**: Contains Hebrew source texts (e.g., `hebrew.txt`, `hebrew_combined.txt`, historical and medical texts).
- **lat/**: Contains Latin source texts (e.g., `latin.txt`, `latin_combined.txt`, and specialized treatises).
- **voy/**: Contains Voynich manuscript transcriptions in various formats (e.g., `currier.txt`, `takahashi.txt`).
- **MUSE/**: Main codebase for multilingual word embedding alignment. Includes:
  - `src/`: Core Python modules for dictionary building, model training, evaluation, and utilities.
  - `supervised.py`: Script for supervised alignment using bilingual dictionaries.
  - `unsupervised.py`: Script for unsupervised alignment without parallel data.
  - `translate.py`: Script to translate text using learned word mappings.
  - `demo.ipynb`: Jupyter notebook demonstrating embedding loading and nearest neighbor search.
  - `data/`: Contains evaluation datasets and scripts for downloading them.
  - `dumped/`: Stores experiment outputs, trained models, and mappings.
- **add_collapse_score.py**: Calculates a 'collapse score' for mapping files, measuring mapping diversity.
- **run_exp.sh**: Bash script to automate the workflow: training fastText models, running MUSE alignment, and translation.
- **sefer_refuot_model_3_32.vec**, **takahashi_model_3_32.vec**: Pre-trained fastText embedding files for Hebrew and Voynich texts.
- **final_scores_all_pairs.csv**, **all_maps.txt**, **all_trans.txt**: Results and mappings from experiments.

## Installation
1. **Install fastText**
   ```bash
   wget https://github.com/facebookresearch/fastText/archive/v0.9.2.zip
   unzip v0.9.2.zip
   cd fastText-0.9.2
   make
   ```
2. **Install FAISS**
   Follow the [FAISS Installation Guide](https://github.com/facebookresearch/faiss/blob/main/INSTALL.md) or use pip:
   ```bash
   pip install faiss-cpu
   ```
3. **Clone MUSE repository**
   ```bash
   git clone https://github.com/facebookresearch/MUSE.git
   ```

## Usage
- **Train Embeddings**: Use `run_exp.sh` to train fastText models for your source and target languages.
- **Align Embeddings**: Run MUSE scripts (`supervised.py` or `unsupervised.py`) to align embeddings and generate mapping files.
- **Translate Text**: Use `translate.py` to translate source text using the learned mappings.
- **Evaluate Mappings**: Use `add_collapse_score.py` to assess the diversity of generated mappings.

## Example Workflow
1. Prepare your source and target text files in `heb/`, `lat/`, or `voy/`.
2. Run `run_exp.sh` with appropriate language codes:
   ```bash
   bash run_exp.sh heb lat
   ```
3. Inspect results in the `dumped/` directory and output files like `human_readable_map.txt` and `translated_text.txt`.
4. Calculate collapse scores:
   ```bash
   python add_collapse_score.py
   ```

## References
- [MUSE: Multilingual Unsupervised and Supervised Embeddings](https://github.com/facebookresearch/MUSE)
- [fastText: Library for Efficient Text Classification and Representation Learning](https://fasttext.cc/)
- [FAISS: Facebook AI Similarity Search](https://github.com/facebookresearch/faiss)

---
For more details, see the code and comments in each script and the MUSE documentation.
