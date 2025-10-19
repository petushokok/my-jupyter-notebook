FROM quay.io/jupyter/scipy-notebook:latest

# Системные зависимости (одним слоем) + очистка кеша apt
USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libnss3 libnspr4 libatk1.0-0 libatk-bridge2.0-0 libatspi2.0-0 \
        libxcomposite1 libxdamage1 graphviz \
    && rm -rf /var/lib/apt/lists/*

USER jovyan
RUN pip install playwright
RUN python -m playwright install chromium

COPY --chown=1000:100 requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt
