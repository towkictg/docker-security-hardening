# Docker Security Best Practices

- Do not expose Docker daemon socket
- Use non-root containers
- Use read-only filesystem
- Apply Seccomp/AppArmor/SELinux
- Integrate vulnerability scanning in CI/CD