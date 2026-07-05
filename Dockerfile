# Stage 1: Tải base image và cài đặt dependencies mỏng nhẹ
FROM vllm/vllm-openai:v0.22.1 AS builder
USER root
RUN apt-get update
RUN apt-get install -y curl
RUN rm -rf /var/lib/apt/lists/*

# Stage 2: Tách riêng layer chứa script
FROM builder AS final
WORKDIR /workspace
COPY entrypoint.sh /workspace/entrypoint.sh
RUN chmod +x /workspace/entrypoint.sh

EXPOSE 8000
ENTRYPOINT ["/workspace/entrypoint.sh"]