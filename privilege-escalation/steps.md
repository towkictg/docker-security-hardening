# Docker Privilege Escalation using Docker Group

## Attack Description
Users in the docker group can mount the host filesystem and gain root privileges.

## Attack Example
- Run container as root
- Mount host filesystem
- Modify /etc/shadow
- Gain host root access

## Mitigation
- Avoid docker group misuse
- Run containers as non-root users
- Specify USER in Dockerfile

## Commands
sudo adduser low1
sudo usermod -aG docker low1
docker build -t my-low1-image .