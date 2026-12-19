# ☁️ Lab 02: Provisionamento EC2, IAM, Acesso Seguro (SSM/SSH) e Push para Amazon ECR

## 🎯 Objetivo
Configurar um ambiente local de desenvolvimento (VM Ubuntu) integrado à AWS, provisionar uma instância EC2 (`bia-dev`) via linha de comando, validar conexões administrativas via **AWS Systems Manager (SSM)** e **SSH**, realizar o build de uma aplicação containerizada com **Docker** e enviar a imagem para o **Amazon ECR**.

---

## 🛠️ Tecnologias e Serviços Utilizados
* **Cloud AWS:** EC2, IAM (Users, Roles e Instance Profiles), Systems Manager (Session Manager), VPC e Amazon ECR.
* **Ferramentas & CLI:** AWS CLI v2, SAM CLI, Session Manager Plugin, Node.js, Git e Docker / Docker Compose.
* **Sistemas Operacionais:** Ubuntu (VM local) e Amazon Linux 2023 (Instância EC2).

---

## 📋 Etapas Executadas

### 1. Preparação da VM e Autenticação IAM
* Instalação e validação das ferramentas de linha de comando na VM Ubuntu (`aws-cli`, `sam-cli`, `node` e `session-manager-plugin`).
* Configuração de credenciais via perfil nomeado (`--profile formacaoaws`) e validação de identidade com `aws sts get-caller-identity`.

### 2. Provisionamento da Instância EC2 (`bia-dev`) e Permissões IAM
* Clonagem do repositório da aplicação e execução de script de automação (`lancar_ec2_zona_a.sh`) para criação da instância EC2 `t3.micro`.
* Associação da IAM Role `role-acesso-ssm` à instância com as políticas gerenciadas:
  * `AmazonSSMManagedInstanceCore` (habilita acesso sem chave SSH via SSM)
  * `AmazonEC2FullAccess`, `AmazonRDSFullAccess` e `AmazonECS_FullAccess`

### 3. Acesso Remoto: SSM vs. SSH
* **Conexão via SSM Session Manager (sem necessidade de abrir porta 22 ou gerenciar chaves `.pem`):**
  ```bash
  aws ssm start-session --target <INSTANCE_ID>
  ```
* **Conexão tradicional via SSH:**
  ```bash
  ssh -i "chave.pem" ec2-user@<PUBLIC_DNS_EC2>
  ```

### 4. Build da Aplicação Docker e Push para o Amazon ECR
* Build local da aplicação full-stack (Node.js/Vite + PostgreSQL + Redis) e validação funcional na porta `3001`.
* Autenticação do Docker no registro privado do Amazon ECR e envio (`push`) da imagem para a nuvem:
  ```bash
  aws ecr get-login-password --region us-east-2 | docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.us-east-2.amazonaws.com
  docker push <ACCOUNT_ID>about:sanitized
  ```

---

## 💡 Principais Aprendizados (Segurança e Arquitetura)
* **Menor Privilégio e Roles:** Uso de *IAM Instance Profiles* evita armazenar chaves de acesso (`Access Key`/`Secret Key`) dentro de servidores EC2.
* **Hardening de Acesso:** O **AWS SSM Session Manager** elimina a exposição da porta `22` (SSH) na internet e centraliza a auditoria de sessões via IAM.
* **Fluxo de Containers:** Integração ponta a ponta entre build local com Docker e armazenamento seguro de imagens no ECR para futuros deploys em ECS.
