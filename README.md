# Docker Swarm Cluster Local com Vagrant

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/Docker-Latest-blue.svg)](https://www.docker.com/)
[![Vagrant](https://img.shields.io/badge/Vagrant-Latest-blue.svg)](https://www.vagrantup.com/)

## 📋 Descrição

Este projeto automatiza a criação de um **cluster Docker Swarm local** utilizando máquinas virtuais gerenciadas pelo Vagrant. O projeto foi desenvolvido para demonstrar como implementar orquestração de containers sem necessidade de configuração manual, melhorando a produtividade e consistência do ambiente de desenvolvimento.

Com este projeto, você terá um ambiente pronto para testar e aprender sobre:

- Docker Swarm e orquestração de containers
- Gerenciamento de clusters distribuídos
- Provisionamento automatizado com Vagrant
- Infraestrutura como código (IaC)

## 🎯 Objetivo

Criar e configurar automaticamente um cluster Docker Swarm composto por:

- **1 Master (Manager Node)**: Responsável por gerenciar o cluster
- **3 Workers**: Nós que executam os containers

## 🏗️ Arquitetura

```
┌──────────────────────────────────────────────────────┐
│          Docker Swarm Cluster                        │
├──────────────────────────────────────────────────────┤
│                                                      │
│  ┌──────────────────┐      ┌─────────────────────┐  │
│  │    MASTER        │      │   WORKERS (node01,  │  │
│  │  Manager Node    │◄────►│   node02, node03)   │  │
│  │ 10.10.10.100     │      │  10.10.10.101-103   │  │
│  └──────────────────┘      └─────────────────────┘  │
│                                                      │
└──────────────────────────────────────────────────────┘
```

## 📦 Requisitos

Antes de começar, certifique-se de ter instalado:

- **Vagrant** (versão 2.2.0+) - [Download](https://www.vagrantup.com/downloads)
- **VirtualBox** (versão 6.0+) - [Download](https://www.virtualbox.org/wiki/Downloads)
- **Git** (opcional, para clonar o repositório)
- Mínimo **4GB de RAM** disponível na máquina host
- Processador com suporte a virtualização habilitado

## 🚀 Como Usar

### 1. Clonar o Repositório

```bash
git clone https://github.com/gleriston/docker-swarm-vagrant.git
cd docker-swarm-vagrant
```

### 2. Preparar os Arquivos

Certifique-se de que os seguintes arquivos estão no diretório do projeto:

```
.
├── Vagrantfile      # Definição das máquinas virtuais
├── docker.sh        # Script de instalação do Docker
├── master.sh        # Script para inicializar o Swarm Manager
├── worker.sh        # Script para adicionar Workers ao Swarm
└── README.md        # Este arquivo
```

### 3. Iniciar o Cluster

```bash
# Iniciar todas as máquinas virtuais e provisionar automaticamente
vagrant up
```

Este comando irá:

- Criar 4 máquinas virtuais (1 master + 3 workers)
- Instalar Docker em todas as máquinas
- Inicializar o Docker Swarm no master
- Adicionar os workers ao cluster

⏱️ **Tempo estimado**: 5-10 minutos (depende da velocidade de download)

### 4. Verificar o Status do Cluster

```bash
# Acessar o nó master
vagrant ssh master

# Dentro da máquina master, listar os nós do cluster
docker node ls

# Ver informações detalhadas do swarm
docker swarm tokens
```

Você verá uma saída similar a:

```
ID                            HOSTNAME   STATUS    AVAILABILITY   MANAGER STATUS   ENGINE VERSION
abcd1234efgh5678ijkl90mn*     master     Ready     Active         Leader           20.10.x
efgh5678ijkl90mnopqr12st      node01     Ready     Active                          20.10.x
ijkl90mnopqr12stuvwx34yz      node02     Ready     Active                          20.10.x
opqr12stuvwx34yzabcd56ef      node03     Ready     Active                          20.10.x
```

## 💻 Configuração das Máquinas

| Nome   | IP Interno   | CPU | Memória | Imagem             |
| ------ | ------------ | --- | ------- | ------------------ |
| master | 10.10.10.100 | 2   | 1024 MB | bento/ubuntu-22.04 |
| node01 | 10.10.10.101 | 2   | 1024 MB | bento/ubuntu-22.04 |
| node02 | 10.10.10.102 | 2   | 1024 MB | bento/ubuntu-22.04 |
| node03 | 10.10.10.103 | 2   | 1024 MB | bento/ubuntu-22.04 |

## 📝 Descrição dos Scripts

### Vagrantfile

Define a configuração das 4 máquinas virtuais, incluindo:

- Número de CPUs e memória
- IPs privados fixos
- Provedores (VirtualBox)
- Scripts de provisionamento

### docker.sh

Script de instalação do Docker que:

- Adiciona o repositório oficial do Docker
- Instala Docker Engine e Docker Compose
- Configura o usuário Vagrant para usar Docker sem sudo
- Inicia o serviço Docker

### master.sh

Script de inicialização do manager que:

- Inicializa o Docker Swarm
- Gera token de autenticação para workers
- Salva o token em arquivo compartilhado
- Exibe informações do cluster

### worker.sh

Script que adiciona os nós workers que:

- Aguarda disponibilidade do master
- Executa comando de join do swarm
- Conecta o worker ao cluster como nó de trabalho

## 🔧 Comandos Úteis

### Gerenciar Máquinas Virtuais

```bash
# Verificar status das VMs
vagrant status

# Pausar todas as VMs
vagrant suspend

# Retomar as VMs
vagrant resume

# Destruir todas as VMs (não recuperável)
vagrant destroy -f

# SSH em uma máquina específica
vagrant ssh master
vagrant ssh node01
```

### Gerenciar Docker Swarm

```bash
# Listar nós do cluster
docker node ls

# Informações do swarm
docker swarm tokens

# Executar um serviço no cluster
docker service create --name meu-app -p 8080:80 nginx

# Listar serviços
docker service ls

# Ver detalhes de um serviço
docker service ps meu-app

# Remover um serviço
docker service rm meu-app
```

## 📊 Exemplo: Executar uma Aplicação

```bash
# Acessar o master
vagrant ssh master

# Criar um serviço com 3 réplicas
docker service create \
  --name web-server \
  --replicas 3 \
  -p 8080:80 \
  nginx

# Acompanhar distribuição dos containers
docker service ps web-server

# Acessar a aplicação
curl http://localhost:8080
```

## 🔍 Troubleshooting

### Problema: "Vagrant box not found"

```bash
# Atualizar ou baixar a box corretamente
vagrant box add bento/ubuntu-22.04
```

### Problema: "VirtualBox not found"

Certifique-se de que VirtualBox está instalado e adicione ao PATH do sistema.

### Problema: Workers não conectam ao Swarm

```bash
# Verificar logs do provisioning
vagrant provision

# Acessar a máquina e investigar
vagrant ssh node01
sudo systemctl status docker
docker swarm join-token worker
```

### Problema: Não consegue conectar via SSH

```bash
# Verificar status das VMs
vagrant status

# Recarregar as VMs
vagrant reload
```

## 📚 Recursos Adicionais

- [Documentação Docker Swarm](https://docs.docker.com/engine/swarm/)
- [Documentação Vagrant](https://www.vagrantup.com/docs)
- [Vagrant Cloud - Box Images](https://app.vagrantup.com/boxes/search)
- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)

## 👨‍💻 Autor

**Gleriston Castro**

## 📄 Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo LICENSE para mais detalhes.

## 🤝 Contribuições

Contribuições são bem-vindas! Sinta-se livre para:

- Reportar bugs
- Sugerir novas funcionalidades
- Fazer pull requests

## 📞 Suporte

Se encontrar problemas ou tiver dúvidas:

1. Verifique o seção de Troubleshooting
2. Consulte a documentação oficial
3. Abra uma issue no repositório
