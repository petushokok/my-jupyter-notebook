FROM quay.io/jupyter/scipy-notebook:ubuntu-24.04

# Системные зависимости (одним слоем) + очистка кеша apt
USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libnss3 libnspr4 libatk1.0-0 libatk-bridge2.0-0 libatspi2.0-0 \
        libxcomposite1 libxdamage1 graphviz \
	wget curl build-essential \
        software-properties-common \
    && rm -rf /var/lib/apt/lists/*

RUN wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb && \
    dpkg -i cuda-keyring_1.1-1_all.deb && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        cuda-toolkit-11-8 \
        cuda-libraries-11-8 \
        cuda-cudart-11-8 \
        cuda-cudart-dev-11-8 && \
    rm -f cuda-keyring_1.1-1_all.deb

ENV CUDA_HOME=/usr/local/cuda
ENV PATH=${CUDA_HOME}/bin:${PATH}
ENV LD_LIBRARY_PATH=${CUDA_HOME}/lib64:${LD_LIBRARY_PATH}
ENV CUDA_VERSION=11.8

# Устанавливаем cuDNN (опционально, но рекомендуется)
RUN  \
    apt-get install -y --no-install-recommends \
        libcudnn8-cuda-11 \
        libcudnn8-dev-cuda-11 && \
    rm -rf /var/lib/apt/lists/*

USER jovyan
RUN pip install torch --no-cache-dir \
    --index-url https://download.pytorch.org/whl/cu118
