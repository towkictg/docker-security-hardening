# Linux Namespaces

Namespaces isolate container resources from the host.

## Types
- PID
- Network
- Mount
- IPC
- UTS
- User
- Cgroup

## Example
docker run --pid-limit 50 nginx

Purpose: process isolation.