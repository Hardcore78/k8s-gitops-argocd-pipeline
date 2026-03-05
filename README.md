# ⚡ Hybrid GitOps & Industrial CI/CD Pipeline on Kubernetes

![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![ArgoCD](https://img.shields.io/badge/Argo_CD-EF6B3B?style=for-the-badge&logo=argo&logoColor=white)
![Helm](https://img.shields.io/badge/Helm-0F1689?style=for-the-badge&logo=helm&logoColor=white)
![OpenTofu](https://img.shields.io/badge/OpenTofu-FFDA66?style=for-the-badge&logo=opentofu&logoColor=black)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![React](https://img.shields.io/badge/React-61DAFB?style=for-the-badge&logo=react&logoColor=black)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)

Plateforme d'intégration et de déploiement continus illustrant l'implémentation comparative des deux paradigmes majeurs de livraison moderne sur Kubernetes : le **mode Push (CI/CD classique)** et le **mode Pull GitOps (ArgoCD)**, adossée à une application 3-tiers complète.

---

## 🎯 Paradigmes de Déploiement : Push vs Pull (GitOps)

```mermaid
graph TD
    subgraph "1. Mode Push (Développement local / k3d)"
        Dev1[Développeur Push Git] --> Pipe1[GitLab CI Pipeline]
        Pipe1 -->|Build & Test| Reg1[Container Registry]
        Pipe1 -->|kubectl apply / helm upgrade| K3D[Cluster k3d Dev]
    end

    subgraph "2. Mode Pull GitOps (Production / k3s + Incus)"
        Dev2[Développeur Update Git Values] --> GitRepo[Dépôt Git / État Désiré]
        Argo[Argo CD Controller] -->|Polling continu / Pull| GitRepo
        Argo -->|Réconciliation automatique| K3S[Cluster k3s Prod]
    end

    style Dev1 fill:#e3f2fd,stroke:#1976d2
    style Pipe1 fill:#bbdefb,stroke:#1976d2
    style K3D fill:#e8f5e9,stroke:#388e3c
    style Dev2 fill:#fff3e0,stroke:#f57c00
    style GitRepo fill:#ffe0b2,stroke:#f57c00
    style Argo fill:#ffccbc,stroke:#d84315
    style K3S fill:#f1f8e9,stroke:#558b2f
```

---

## 🏗️ Architecture Technique de la Stack

- **Application 3-Tiers :**
  - **Frontend :** SPA moderne React (Vite.js) servie via reverse proxy Nginx haute performance.
  - **Backend :** API REST asynchrone FastAPI (Python 3.11) avec probes de vivacité / disponibilité (`/health`).
  - **Base de données :** PostgreSQL 15 déployé en `StatefulSet` avec persistance `PersistentVolumeClaim`.
- **Infrastructure as Code (IaC) :**
  - Provisioning d'instances virtualisées via **Incus** et **OpenTofu**.
  - Installation automatisée d'un cluster **k3s** via Cloud-Init.
- **Packaging Applicatif :**
  - Helm Charts standardisés (`helloworld/` et `argo-cd/`).
  - Pattern **App-of-Apps** pour orchestrer le déploiement multi-applications.

---

## 🚀 Guide de Déploiement Rapide

### Option A : Déploiement en Mode Push (Dev k3d)

```bash
# 1. Créer le cluster k3d
k3d cluster create helloworld   --agents 1   -p "30080:30080@agent:0"   -p "30081:30081@agent:0"

# 2. Déployer via Helm
helm upgrade --install helloworld ./helm/helloworld   --namespace dev   --create-namespace
```

### Option B : Déploiement en Mode Pull GitOps (Incus + OpenTofu + ArgoCD)

```bash
# 1. Provisionner l'infrastructure k3s
cd infra-tofu/
cp terraform.tfvars.example terraform.tfvars
tofu init
tofu apply --auto-approve

# 2. Déployer ArgoCD et l'App-of-Apps
helm upgrade --install argocd ./helm/argo-cd -n argocd --create-namespace
kubectl apply -f bootstrap/argocd-helloworld.yaml

# 3. Accéder à l'interface ArgoCD
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

---

## 📁 Arborescence du Projet

```
.
├── .github/workflows/
│   └── app-ci.yml                  # GitHub Actions CI (Backend tests & Frontend build)
├── app/
│   ├── backend/                    # API FastAPI Python (Dockerfile, code, tests)
│   ├── frontend/                   # Client React Vite (Dockerfile, components)
│   └── postgres/                   # Manifestes StatefulSet PostgreSQL
├── helm/
│   ├── argo-cd/                    # Chart & configurations ArgoCD
│   └── helloworld/                 # Chart applicatif 3-tiers
├── infra-tofu/                     # OpenTofu + Incus + k3s Cloud-Init
├── clusters/                       # Configurations des agents de cluster
├── bootstrap/                      # Manifestes de démarrage GitOps
├── .gitlab-ci.yml                  # Pipeline CI/CD GitLab
├── .gitignore
└── README.md
```

---

## 👥 Équipe et Contributeurs

Ce projet a été conçu et réalisé dans le cadre du cursus **Master 2 DevOps & Cloud Architecture** par :
- **[Sofiane MAHI-MOUSSA](https://github.com/Hardcore78)** (Lead Architecture GitOps, CI/CD Pipelines & Packaging Helm)
- **Bilal ZIANI** (Infrastructure OpenTofu & Incus Provisioning)
- **Jolhan SLAMA** (Développement Application 3-Tiers & Tests d'Intégration)
