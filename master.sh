#!/bin/bash

set -e

echo "=== Inicializando Docker Swarm Manager ==="

# Aguardar Docker estar pronto
sleep 5

# Inicializar o Swarm no nó master
docker swarm init --advertise-addr=10.10.10.100

echo "=== Docker Swarm Manager inicializado ==="

# Gerar token para workers e salvar em arquivo compartilhado
docker swarm join-token worker | grep "docker swarm join" > /vagrant/join_token.sh
chmod +x /vagrant/join_token.sh

echo "=== Token de worker salvo em /vagrant/join_token.sh ==="

# Exibir informações do cluster
echo ""
echo "=== Informações do Cluster ==="
docker node ls
docker swarm tokens