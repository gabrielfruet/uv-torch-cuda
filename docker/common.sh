#!/bin/bash
set -e

echo "========================================"
echo "CUDA Version Test"
echo "========================================"

# Show CUDA environment
nvidia-smi || echo "nvidia-smi not available"
echo ""

# Run tests using venv python
echo "========================================"
echo "Running tests..."
echo "========================================"
uv run pytest

echo ""
echo "========================================"
echo "All tests completed successfully!"
echo "========================================"
