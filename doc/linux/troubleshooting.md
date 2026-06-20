# Linux Troubleshooting

---

## Issue #001 - SSH Connection Refused

### Symptoms

Unable to connect via SSH.

### Checks

systemctl status sshd

ss -tulnp | grep 22

### Root Cause

sshd service stopped.

### Resolution

systemctl start sshd

### Prevention

Enable service on boot.

systemctl enable sshd

---

## Issue #002 - Disk Full

### Symptoms

Application unable to write logs.

### Checks

df -h

du -sh *

### Root Cause

Log files consumed filesystem.

### Resolution

Archive/Delete old logs.

### Prevention

Implement log rotation.

---