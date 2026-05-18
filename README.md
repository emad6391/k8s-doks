# 🚀 k8s-doks

Production-oriented Kubernetes platform on DigitalOcean Kubernetes (DOKS) using Terraform, Helm, and Kubernetes manifests.

This project demonstrates Infrastructure as Code (IaC) practices for provisioning and managing Kubernetes infrastructure on DigitalOcean.

---

# 🧠 Overview

This repository provisions and manages Kubernetes infrastructure on DigitalOcean using reusable Terraform modules and Kubernetes configuration.

The platform currently includes:

- DigitalOcean Kubernetes (DOKS) cluster
- Terraform-based infrastructure provisioning
- Kubernetes application deployment
- Helm-based packaging
- Ingress configuration
- Load balancing
- Multi-environment structure

---

# 🏗️ Architecture

text
User
  ↓
Load Balancer
  ↓
Ingress Controller
  ↓
Kubernetes Service
  ↓
Pods