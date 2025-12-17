#!/bin/bash

set -e

echo "=== Iniciando instalação do Docker ==="

# Atualizar pacotes
apt-get update
apt-get upgrade -y

# Instalar dependências
apt-get install -y \
  ca-certificates \
  curl \
  gnupg \
  lsb-release

# Adicionar chave GPG oficial do Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Configurar repositório do Docker
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

# Instalar Docker
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Instalar Docker Compose standalone
DOCKER_COMPOSE_VERSION="2.20.2"
curl -fsSL "https://github.com/docker/compose/releases/download/v${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Adicionar usuário vagrant ao grupo docker
usermod -aG docker vagrant

# Iniciar Docker
systemctl start docker
systemctl enable docker

echo "=== Docker instalado com sucesso ==="
docker --version
docker-compose --version