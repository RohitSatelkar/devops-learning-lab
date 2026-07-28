# Linux Services and systemd

## Objective

Learn how Linux manages services using systemd and the systemctl command.

---

# What is a Service?

A service (daemon) is a background program that starts automatically or manually and provides functionality to the operating system or applications.

Examples

- sshd
- nginx
- docker
- mysql
- httpd

---

# What is systemd?

systemd is the default service manager in most modern Linux distributions.

Responsibilities

- Boot process
- Service management
- Logging
- Process supervision
- Dependency management

---

# What is systemctl?

`systemctl` is the command-line utility used to manage services controlled by systemd.

---

# Check Service Status

```bash
systemctl status sshd
```

Example Output

```
Active: active (running)
```

---

# Start a Service

```bash
sudo systemctl start nginx
```

---

# Stop a Service

```bash
sudo systemctl stop nginx
```

---

# Restart a Service

```bash
sudo systemctl restart nginx
```

---

# Reload Configuration

Reloads configuration without stopping the service.

```bash
sudo systemctl reload nginx
```

---

# Enable Service at Boot

```bash
sudo systemctl enable docker
```

---

# Disable Service

```bash
sudo systemctl disable docker
```

---

# Check if Service is Enabled

```bash
systemctl is-enabled docker
```

---

# List Running Services

```bash
systemctl list-units --type=service
```

---

# List Failed Services

```bash
systemctl --failed
```

---

# View Logs

View logs for a service.

```bash
journalctl -u nginx
```

Follow logs in real time

```bash
journalctl -fu nginx
```

Today's logs

```bash
journalctl --since today
```

Last one hour

```bash
journalctl --since "1 hour ago"
```

---

# Service Unit Files

Location

```
/usr/lib/systemd/system/

/etc/systemd/system/
```

Example

```
nginx.service
docker.service
```

---

# Reload systemd Configuration

After modifying a unit file.

```bash
sudo systemctl daemon-reload
```

---

# Boot Targets

View default target

```bash
systemctl get-default
```

Change default target

```bash
sudo systemctl set-default multi-user.target
```

Common Targets

| Target | Description |
|---------|-------------|
| multi-user.target | Command-line mode |
| graphical.target | GUI mode |
| rescue.target | Rescue mode |
| emergency.target | Emergency mode |

---

# Real World Example

A Spring Boot application running as a Linux service stops unexpectedly.

Troubleshooting Steps

1. Check service status

```bash
systemctl status springboot
```

2. View logs

```bash
journalctl -u springboot
```

3. Restart service

```bash
systemctl restart springboot
```

4. Verify status

```bash
systemctl status springboot
```

---

# Best Practices

- Enable required services on boot.
- Review logs before restarting a service.
- Use `reload` when configuration changes don't require a restart.
- Keep custom service files in `/etc/systemd/system`.

---

# Common Mistakes

❌ Restarting without checking logs.

❌ Forgetting `daemon-reload` after editing a unit file.

❌ Disabling critical system services.

---

# Interview Questions

1. What is systemd?
2. Difference between a service and a process?
3. Difference between restart and reload?
4. What does `systemctl enable` do?
5. Where are service unit files stored?
6. How do you check failed services?
7. How do you view logs of a service?
8. Difference between systemd and init?
9. What is a daemon?
10. How do you create a custom service?

---

# Hands-on Lab

- Check the status of the SSH service.
- Stop and start a service.
- Enable a service at boot.
- Disable a service.
- View logs using `journalctl`.
- Restart a service and verify its status.