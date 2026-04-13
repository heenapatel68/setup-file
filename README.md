# Netflix DevSecOps Project — Azure Setup

## VM Requirement
- OS: Ubuntu 22.04 LTS
- Size: Standard_B2s (2 vCPU, 8GB RAM)
- Disk: 30 GB

---

## Files — Run in Order

| File | Tool | Port |
|---|---|---|
| `1_java.sh` | Java JDK 17 | - |
| `2_jenkins.sh` | Jenkins | 8080 |
| `3_docker.sh` | Docker | - |
| `4_sonarqube.sh` | SonarQube | 9000 |
| `5_trivy.sh` | Trivy | - |
| `6_node_exporter.sh` | Node Exporter | 9100 |
| `7_prometheus.sh` | Prometheus | 9090 |
| `8_grafana.sh` | Grafana | 3000 |
| `9_kubernetes.sh` | Kubernetes | - |
| `10_argocd.sh` | ArgoCD | 30080 |
| `11_Jenkinsfile` | Jenkins Pipeline | - |
| `12_k8s_manifests.yaml` | K8s Deployment + Service | 30081 |

---

## Azure NSG — Open These Ports

| Port | Tool |
|---|---|
| 22 | SSH |
| 8080 | Jenkins |
| 9000 | SonarQube |
| 9090 | Prometheus |
| 9100 | Node Exporter |
| 3000 | Grafana |
| 30080 | ArgoCD |
| 30081 | Netflix App (via K8s) |
| 8081 | Netflix App (via Docker) |

---

## Replace These Values in 11_Jenkinsfile and 12_k8s_manifests.yaml

```
<YOUR_TMDB_API_KEY>         → get from themoviedb.org
<YOUR_DOCKERHUB_USERNAME>   → your DockerHub username
<YOUR_EMAIL>                → your email for notifications
```

---

## Access Points

```
Jenkins:     http://<vm-ip>:8080
SonarQube:   http://<vm-ip>:9000
Prometheus:  http://<vm-ip>:9090
Grafana:     http://<vm-ip>:3000
ArgoCD:      https://<vm-ip>:30080
Netflix App: http://<vm-ip>:30081
```

---

## Grafana Dashboard IDs

| ID | Dashboard |
|---|---|
| 1860 | Node Exporter (server metrics) |
| 9964 | Jenkins metrics |

---

## Source Code Repo
https://github.com/N4si/DevSecOps-Project
