#!/bin/bash

set -e

MASTER_IP=${1:-10.10.10.100}

echo "=== Adicionando node ao Docker Swarm como Worker ==="

# Aguardar Docker estar pronto e o master ter gerado o token
sleep 10

# Aguardar arquivo de token ser criado
for i in {1..30}; do
  if [ -f /vagrant/join_token.sh ]; then
    echo "Token encontrado, unindo ao swarm..."
    break
  fi
  echo "Aguardando token de join... ($i/30)"
  sleep 2
done

# Executar comando de join usando o token gerado
if [ -f /vagrant/join_token.sh ]; then
  bash /vagrant/join_token.sh
  echo "=== Node adicionado ao Swarm com sucesso ==="
else
  echo "ERRO: Token não foi gerado pelo master"
  exit 1
fi