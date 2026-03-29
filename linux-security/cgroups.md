# Control Groups (Cgroups)

Cgroups limit resource usage of containers.

## Example
docker run --cpus="0.5" nginx

## Controls
- CPU usage
- Memory usage
- Block I/O
- Network resources

Used to prevent DoS attacks.