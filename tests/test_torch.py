import pytest
import torch


def test_torch_installed():
    """Verify torch is installed and has a version."""
    assert torch.__version__ is not None
    print(f"Torch version: {torch.__version__}")


def test_cuda_available():
    """Verify CUDA is available and report GPU info."""
    assert torch.cuda.is_available(), "CUDA not available"
    print(f"CUDA available: {torch.cuda.is_available()}")
    print(f"CUDA version: {torch.version.cuda}")
    print(f"GPU count: {torch.cuda.device_count()}")
    for i in range(torch.cuda.device_count()):
        print(f"  GPU {i}: {torch.cuda.get_device_name(i)}")


def test_basic_tensor_ops_cpu():
    """Test basic tensor operations on CPU."""
    x = torch.randn(100, 100)
    y = x @ x.T
    assert y.shape == (100, 100)
    assert y.dtype == torch.float32


def test_gpu_tensor_creation():
    """Verify GPU tensor creation and basic operations."""
    if not torch.cuda.is_available():
        pytest.skip("CUDA not available")
    
    device = torch.device("cuda:0")
    
    # Test tensor creation
    x = torch.randn(1000, 1000, device=device)
    assert x.device.type == "cuda"
    
    # Test matrix multiplication
    y = x @ x.T
    assert y.device.type == "cuda"
    assert y.shape == (1000, 1000)
    
    # Test element-wise operations
    z = torch.nn.functional.relu(x)
    assert z.device.type == "cuda"
    
    print(f"GPU tensor operations successful on {torch.cuda.get_device_name(0)}")


def test_gpu_memory():
    """Test GPU memory allocation."""
    if not torch.cuda.is_available():
        pytest.skip("CUDA not available")
    
    device = torch.device("cuda:0")
    
    # Allocate and free tensor
    x = torch.randn(10000, 10000, device=device)
    initial_memory = torch.cuda.memory_allocated(device)
    
    del x
    torch.cuda.empty_cache()
    
    final_memory = torch.cuda.memory_allocated(device)
    print(f"GPU memory test passed. Allocated: {final_memory / 1e6:.2f} MB")
