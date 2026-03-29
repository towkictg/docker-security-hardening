# Vulnerability Scanning using Trivy

## Installation
wget https://github.com/aquasecurity/trivy/releases/download/v0.20.0/trivy_0.20.0_Linux-64bit.tar.gz
tar zxvf trivy_0.20.0_Linux-64bit.tar.gz
sudo mv trivy /usr/local/bin
trivy --version

## Scan Docker Image
docker pull python
trivy image python

## Scan High Severity Vulnerabilities
trivy image --severity HIGH python

## Purpose
Identify vulnerabilities in container images before deployment.