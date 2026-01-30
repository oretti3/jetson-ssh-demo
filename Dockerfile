# Base image for Jetson (L4T r36.2.0 / JetPack 6) containing PyTorch
FROM dustynv/l4t-pytorch:r36.2.0

# Set environment variables to prevent interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Update and upgrade system packages
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    git \
    cmake \
    build-essential \
    curl \
    wget \
    gnupg2 \
    ca-certificates \
    lsb-release \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Install Python packages
# ultralytics: for YOLOv8
# jupyterlab: for interactive development
# matplotlib: for inline visualization
# seaborn, ipywidgets: additional useful tools for notebooks
RUN pip3 install --no-cache-dir --upgrade pip && \
    pip3 install --no-cache-dir --index-url https://pypi.org/simple \
    "numpy<2" \
    ultralytics \
    jupyterlab \
    matplotlib \
    seaborn \
    ipywidgets

# Set the working directory
WORKDIR /workspace

# Expose JupyterLab port
EXPOSE 8888

# Start JupyterLab without password/token for easy access in local dev
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''", "--NotebookApp.password=''"]
