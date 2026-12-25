FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# 下載映像檔時先找 Google 的快取，找不到才去 Docker Hub
# 用途：很多人同時練習時，不容易撞到 Docker Hub 的下載上限
RUN mkdir -p /etc/docker \
  && echo '{ "registry-mirrors": ["https://mirror.gcr.io"] }' > /etc/docker/daemon.json
