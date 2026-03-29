# Docker Security Hardening

This project demonstrates **Docker container security hardening techniques** including:

* Seccomp profiles
* Privilege restriction
* CVE mitigation
* Container auditing
* Best practices enforcement

The repository also provides an **executable security script** that automatically applies security settings to Docker.

---

## Requirements

* Linux system (Ubuntu / Kali / Debian recommended)
* Docker installed OR internet access to install Docker
* sudo/root privileges

---

## Repository Structure

```
docker-security-hardening/
│
├── enforce-security.sh      # Executable hardening script
├── README.md
├── report/
├── trivy/
├── privilege-escalation/
├── cve-2019-13139/
├── linux-security/
├── docker-audit/
├── best-practices/
└── images/
```

---

## How to Use

### 1. Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/docker-security-hardening.git
cd docker-security-hardening
```

---

### 2. Make Script Executable

```bash
chmod +x enforce-security.sh
```

---

### 3. Run Security Hardening

```bash
sudo ./enforce-security.sh
```

This script will:

* Install Docker (if missing)
* Enable Docker security features
* Apply Seccomp restrictions
* Disable privileged containers
* Apply capability dropping
* Enable auditing recommendations

---

### 4. Run Secure Container Example

```bash
docker run \
--security-opt=no-new-privileges \
--cap-drop=ALL \
--read-only \
nginx
```

---

## Security Features Applied

* Principle of Least Privilege
* Seccomp enforcement
* Capability restriction
* Read-only filesystem
* Container isolation

---

## Educational Purpose

This repository was created as part of a **Docker Security Hardening Study Project** demonstrating practical container defense techniques.

---

## Author

Tariqul Islam
M.Eng Information Systems Security
Concordia University
