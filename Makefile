.PHONY: build build-cuda126 build-cuda118 test test-cuda126 test-cuda118 clean

# Build targets
build: build-cuda126 build-cuda118

build-cuda126:
	docker build -f docker/cuda12.Dockerfile -t uv-torch:cu126 .

build-cuda118:
	docker build -f docker/cuda11.Dockerfile -t uv-torch:cu118 .

# Test targets (no volume mounts - everything baked in)
test: test-cuda126 test-cuda118

test-cuda126:
	@echo "=== Testing CUDA 12.6 ==="
	docker run --rm --runtime=nvidia \
		-e NVIDIA_VISIBLE_DEVICES=all \
		uv-torch:cu126
	@echo ""

test-cuda118:
	@echo "=== Testing CUDA 11.8 ==="
	docker run --rm --runtime=nvidia \
		-e NVIDIA_VISIBLE_DEVICES=all \
		uv-torch:cu118
	@echo ""

# Compose targets
compose-test:
	docker compose up --build --remove-orphans

compose-clean:
	docker compose down --rmi local

# Cleanup
clean:
	docker rmi uv-torch:cu126 uv-torch:cu118 2>/dev/null || true

# Info
info:
	@echo "Available targets:"
	@echo "  make build          - Build both images"
	@echo "  make build-cuda126  - Build CUDA 12.6 image"
	@echo "  make build-cuda118  - Build CUDA 11.8 image"
	@echo "  make test           - Test both versions"
	@echo "  make test-cuda126  - Test CUDA 12.6 only"
	@echo "  make test-cuda118  - Test CUDA 11.8 only"
	@echo "  make compose-test   - Run with docker compose"
	@echo "  make clean          - Remove images"
	@echo "  make info           - Show this help"
