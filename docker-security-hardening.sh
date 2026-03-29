#!/bin/bash

echo "========================================="
echo " Docker Security Hardening Script"
echo "========================================="

# ---------- Check Root ----------
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit
fi

# ---------- Update System ----------
echo "[+] Updating system..."
apt update -y

# ---------- Install Docker ----------
if ! command -v docker &> /dev/null
then
    echo "[+] Installing Docker..."
    apt install docker.io -y
fi

systemctl enable docker
systemctl start docker

# ---------- Check Docker Version ----------
echo "[+] Checking Docker version..."
docker version

# ---------- Install Trivy ----------
if ! command -v trivy &> /dev/null
then
    echo "[+] Installing Trivy..."
    apt install wget apt-transport-https gnupg -y
    wget https://github.com/aquasecurity/trivy/releases/latest/download/trivy_0.50.0_Linux-64bit.deb
    dpkg -i trivy_0.50.0_Linux-64bit.deb
fi

# ---------- Pull Test Image ----------
echo "[+] Pulling test image..."
docker pull python

# ---------- Run Vulnerability Scan ----------
echo "[+] Running Trivy scan..."
trivy image python

# ---------- Create Seccomp Profile ----------
echo "[+] Creating Seccomp profile..."

cat <<EOF > seccomp-profile.json
{
  "defaultAction": "SCMP_ACT_ALLOW",
  "syscalls": [
    {
      "names": ["mkdir"],
      "action": "SCMP_ACT_ERRNO"
    }
  ]
}
EOF

# ---------- Run Hardened Container ----------
echo "[+] Running hardened container..."

docker run -d \
--name secure-container \
--security-opt seccomp=seccomp-profile.json \
--cap-drop ALL \
--read-only \
--pids-limit 50 \
--cpus="0.5" \
python sleep 3600

# ---------- Docker Bench Security ----------
echo "[+] Running Docker Bench Security..."

if [ ! -d "docker-bench-security" ]; then
    git clone https://github.com/docker/docker-bench-security.git
fi

cd docker-bench-security
bash docker-bench-security.sh

echo "========================================="
echo " Docker Hardening Completed"
echo "========================================="