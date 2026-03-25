FROM nvidia/cuda:11.8.0-cudnn8-devel-ubuntu20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install curl and git only
RUN apt-get update && apt-get install -y \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:$PATH"

WORKDIR /app

# Install Python and create venv
COPY pyproject.toml /app/
COPY README.md /app/
RUN uv python install 3.12
RUN uv sync --extra "cu118"

# Copy source
COPY tests/ /app/tests/
COPY docker/ /app/docker/
RUN chmod +x /app/docker/common.sh

ENTRYPOINT ["/app/docker/common.sh"]
