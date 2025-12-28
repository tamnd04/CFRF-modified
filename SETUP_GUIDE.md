# CRFR - GPU Setup Guide (Windows)

## Environment Setup Complete ✓

Your virtual environment has been successfully set up with GPU support for your RTX 5060 Ti!

### Installed Dependencies

- **PyTorch**: 2.9.1+cu128 (CUDA 12.8)
- **torchvision**: 0.24.1+cu128
- **torchaudio**: 2.9.1+cu128
- **torch-geometric**: 2.7.0
- **numpy**: 2.4.0
- **tqdm**: 4.67.1
- **nltk**: 3.9.2

### GPU Configuration

- **GPU**: NVIDIA GeForce RTX 5060 Ti
- **CUDA Version**: 12.8
- **cuDNN Version**: 91002
- **GPU Device**: cuda:0

## How to Activate the Virtual Environment

Every time you open a new terminal, activate the virtual environment:

```powershell
.\.venv\Scripts\Activate.ps1
```

## How to Run the Project

According to the original README, the training steps are:

### 1. Pre-train

```powershell
python run.py --pre_train True
```

### 2. Train policy reasoning

```powershell
python run.py --train_reasoning True --learningrate 1e-4 --epoch 20
```

### 3. Train recommendation module

```powershell
python run.py --train_rec True --learningrate 4e-4
```

### 4. Train dialog module

```powershell
python run.py --is_finetune True
```

## Verify GPU Setup

Run the test script to verify GPU is working:

```powershell
python test_gpu.py
```

## Notes

- The project has been configured to use GPU 0 (your RTX 5060 Ti)
- The original code was set for GPU 2, but I've updated it to GPU 0 in `run.py`
- **Note**: The original project required `torch-geometric==1.3.2`, but this version is incompatible with PyTorch 2.9.1. I've installed `torch-geometric==2.7.0` instead, which is compatible with your CUDA 12.8 setup. You may need to adjust the code if there are API changes.

## Troubleshooting

If you encounter any import errors related to torch_geometric, some API changes may have occurred between version 1.3.2 and 2.7.0. The main changes to watch for:

1. Import paths may have changed
2. Some function signatures may be different
3. The `RGCNConv` and `GCNConv` classes are still available but may have slightly different parameters

## System Requirements

- Windows OS
- NVIDIA GPU with CUDA support (RTX 5060 Ti detected)
- Python 3.12.9
- CUDA 12.8 installed

## Additional Setup

Before running the project, you may need to download NLTK data:

```python
import nltk
nltk.download('punkt')
nltk.download('stopwords')
```

Or run this command:

```powershell
python -c "import nltk; nltk.download('punkt'); nltk.download('stopwords')"
```
