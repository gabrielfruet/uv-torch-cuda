# uv-torch

Manage multiple PyTorch installations for different GPUs using UV.

## The Problem

PyTorch requires different builds for different GPU architectures:

| GPU | Architecture | CUDA | PyTorch Build |
|-----|--------------|------|---------------|
| RTX 3060+ | Ampere (SM 8.6+) | 12.6 | `cu126` |
| GTX 1080 Ti | Pascal (SM 6.1) | 11.8 | `cu118` |

Installing the wrong build = runtime crash.

## The Solution

UV's dependency groups + explicit indexes = one project, multiple GPU configurations.

## Install

```bash
# RTX 3060 / Ampere
uv sync --extra cu126

# GTX 1080 Ti / Pascal
uv sync --extra cu118
```

## How It Works

```toml
# pyproject.toml

[project.optional-dependencies]
cu126 = ["torch==2.7.1", "torchvision==0.22.1", "torchaudio==2.7.1"]
cu118 = ["torch==2.7.1", "torchvision==0.22.1", "torchaudio==2.7.1"]

[tool.uv.sources]
torch = [
  { index = "pytorch-cu126", extra = "cu126" },
  { index = "pytorch-cu118", extra = "cu118" },
]
# ... same for torchvision, torchaudio

[[tool.uv.index]]
name = "pytorch-cu126"
url = "https://download.pytorch.org/whl/cu126"
explicit = true

[[tool.uv.index]]
name = "pytorch-cu118"
url = "https://download.pytorch.org/whl/cu118"
explicit = true
```

## Test

```bash
pytest tests/ -v
```
