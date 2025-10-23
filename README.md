# 🚀 EKS FastAPI Autoscaling Lab

Laboratório prático de Kubernetes com **Amazon EKS**, demonstrando deploy de uma **API FastAPI** containerizada no **Amazon ECR**, com **autoscaling** configurado para reagir à carga gerada por requisições assíncronas.  
Inclui **infraestrutura como código (Terraform)**, **CI/CD com GitHub Actions** e monitoramento do cluster em tempo real.

---

## 🧩 Objetivo

Este projeto tem como finalidade demonstrar, de ponta a ponta, como:

1. Criar um **cluster EKS** gerenciado na AWS;
2. Provisionar **nodes EC2** e configurar o **Horizontal Pod Autoscaler (HPA)**;
3. Buildar e publicar uma imagem Docker da aplicação no **ECR**;
4. Fazer o deploy de uma **API FastAPI** em Kubernetes;
5. Simular carga com um **gerador de requisições assíncronas**;
6. Observar o **autoscaling** em ação e o balanceamento automático de pods;
7. Automatizar o pipeline com **GitHub Actions**.

## ⚙️ Requisitos

- **AWS CLI** configurado com permissões para EKS, EC2, ECR e IAM  
- **Terraform >= 1.5**
- **kubectl**
- **Docker**
- **Python 3.10+**

---

## 🧱 Passos Principais

### 1️⃣ Provisionar o EKS

```bash
cd infra
terraform init
terraform apply
