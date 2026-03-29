# Seccomp Security Profile

Seccomp restricts Linux system calls available to containers.

## Example
Blocked syscall:
mkdir → SCMP_ACT_ERRNO

## Run Container
docker run --security-opt seccomp=sec2.json nginx

Result:
mkdir command denied.