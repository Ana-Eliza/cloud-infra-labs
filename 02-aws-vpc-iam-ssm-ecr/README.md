# ☁️ Lab 01: Provisionamento EC2, IAM, Acesso Seguro (SSM/SSH) e Push para Amazon ECR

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

<img width="1358" height="619" alt="03-docker-push-ecr" src="https://github.com/user-attachments/assets/b7c2fb38-eb7b-4445-bc9e-36f2bd7763cd" />
<img width="1378" height="610" alt="02-IAM-politicas-role" src="https://github.com/user-attachments/assets/0bb836b8-0d33-47f9-95ad-329754596c06" />
<img width="1271" height="467" alt="01-autenticacao-IAM" src="https://github.com/user-attachments/assets/3c0cc37c-2eee-4da4-89ff-b271d3965906" />
<img width="1363" height="460" alt="00-conexao-ssm" src="https://github.com/user-attachments/assets/30d9d6f8-58d4-47fc-a4b3-1673b87efd27" />

