# wosik-devops-lab

Lernprojekt DevOps / Public Cloud.

## Ziel
Schrittweiser Aufbau einer kleinen Web-Anwendung (Python/Flask, Status-API)
mit Container, CI/CD, Kubernetes, Infrastructure as Code und Monitoring.

## Geplante Struktur
| Ordner | Inhalt |
|---|---|
| app/ | Flask-Anwendung und Tests (pytest) |
| scripts/ | Bash- und Python-Skripte fuer die Administration |
| docker/ | Dockerfile, docker-compose.yml |
| k8s/ | Kubernetes-Manifeste |
| terraform/ | Infrastructure as Code |
| ansible/ | Playbooks und Rollen |
| monitoring/ | Prometheus und Grafana |
| docs/ | Glossar und Lernfortschritt |

## Lernumgebung
Debian-12-VM (KVM/libvirt), Zugriff per SSH mit Schluessel.

## Sicherheit
Keine Passwoerter, Tokens, IP-Adressen oder Hostnamen im Repository.
