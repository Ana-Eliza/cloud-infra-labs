# 🚀 Lab 03: Deploy Automatizado de Frontend Estático no Amazon S3 e API no ECS

## 🎯 Objetivo
Desacoplar a arquitetura da aplicação **BIA**, configurando a entrega dos arquivos estáticos (*frontend* React/Vite) através de um bucket **Amazon S3** enquanto o *backend* (API) roda em container no **Amazon ECS** (`bia-web`), automatizando o processo de build e sincronização com **Shell Script** e **AWS CLI**.

---

## 🛠️ Tecnologias e Serviços Utilizados
* **Cloud AWS:** Amazon S3 (Static Website Hosting), Amazon ECS (`bia-web`) e IAM (perfis nomeados no AWS CLI).
* **Automação & CLI:** Shell Script (Bash modularizado), AWS CLI (`aws s3 sync`).
* **Frontend & Build:** Node.js, npm, React / Vite.

---

## 📋 Etapas Executadas

### 1. Provisionamento do Bucket Amazon S3
* Criação do bucket `desafios-fundamentaisbia` na região `us-east-2` (Ohio) configurado para hospedagem e entrega de conteúdo estático.

### 2. Modularização do Pipeline de Build com Shell Script
* Estruturação de scripts dedicados (`variaveis.sh`, `react.sh`, `s3.sh` e `deploy.sh`) para padronizar a esteira de publicação por ambiente (ex.: `./deploy.sh hom`):
  * **`react.sh`:** recebe a URL da API como parâmetro (`VITE_API_URL=$API_URL`), instala dependências (`npm install --legacy-peer-deps`) e gera o pacote otimizado de produção (`npm run build`).

### 3. Sincronização Automatizada com o S3 (`aws s3 sync`)
* **`s3.sh`:** realiza o envio incremental da pasta `./bia/client/build/` diretamente para o bucket S3 utilizando o perfil autenticado do AWS CLI (`--profile formacaoaws`):
  ```bash
  aws s3 sync ./bia/client/build/ s3://desafios-fundamentaisbia --profile formacaoaws
  ```
* Validação dos artefatos publicados no bucket (`index.html`, `manifest.json`, ícones e pasta `assets/` com bundles JS/CSS minificados).

### 4. Validação da Integração Frontend (S3) + Backend (ECS)
* Acesso à aplicação no navegador e inspeção das requisições de rede (*DevTools > Network*), confirmando a entrega da interface estática pelo S3 e o consumo das rotas da API (`/versao`, `/tarefas`) servidas pelo cluster **Amazon ECS**.

---

### 5. Arquitetura
<img width="917" height="190" alt="arquitetura" src="https://github.com/user-attachments/assets/a468ece3-58ef-471c-962d-07c1463bc04f" />

---

## 💡 Principais Aprendizados (Arquitetura e DevOps)
* **Arquitetura Desacoplada:** Servir arquivos estáticos direto do **Amazon S3** reduz a carga computacional e os custos dos containers no **ECS**, que passam a processar exclusivamente requisições de API.
* **Automação Reproduzível:** Dividir o deploy em funções Shell (`build` e `envio_s3`) evita erros manuais de configuração de variáveis de ambiente (`VITE_API_URL`) entre ambientes distintos.
* **Sincronização Inteligente:** O comando `aws s3 sync` envia apenas arquivos novos ou modificados, otimizando o tempo de deploy.

---

## 📸 Evidências de Execução
> *(Cole ou arraste aqui os prints dos scripts no VS Code, da execução do `./deploy.sh` no terminal, dos objetos no bucket S3 e da aplicação rodando no navegador)*

<img width="896" height="254" alt="01-criacao-bucket" src="https://github.com/user-attachments/assets/6bf063e5-7a02-4f79-8179-75dbbf32156c" />
<img width="963" height="450" alt="02-build-shellscript-bia" src="https://github.com/user-attachments/assets/763be97c-383a-4305-8418-0dca48fb3cd3" />
<img width="1159" height="643" alt="03-sync-S3" src="https://github.com/user-attachments/assets/a420f619-1f10-46ab-8cdb-c08598a7d184" />
<img width="1358" height="724" alt="04-validacao-" src="https://github.com/user-attachments/assets/e2b2f78c-68f6-4599-81db-3c40c26835fb" />
<img width="1872" height="941" alt="05-Pasta assets evidencia site esta sendo entregue pelo S3" src="https://github.com/user-attachments/assets/601a1cc0-0d2a-4368-bae2-0036d951d8d8" />


