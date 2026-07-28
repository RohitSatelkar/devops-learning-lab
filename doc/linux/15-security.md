# Linux Security

## Objective

Understand Linux security fundamentals, user authentication, SSH hardening, firewall configuration, file security, and security best practices.

---

# What is Linux Security?

Linux security protects the operating system, users, applications, and data from unauthorized access and attacks.

Security focuses on:

- Authentication
- Authorization
- Confidentiality
- Integrity
- Availability

---

# Authentication

Authentication verifies the identity of a user.

Examples

- Username and password
- SSH keys
- Multi-Factor Authentication (MFA)

---

# Authorization

Authorization determines what a user is allowed to do after logging in.

Controlled using:

- Users
- Groups
- Permissions
- ACL

---

# User Security

View users

```bash
cat /etc/passwd
```

Password information

```bash
sudo cat /etc/shadow
```

View groups

```bash
cat /etc/group
```

Lock a user

```bash
sudo passwd -l username
```

Unlock a user

```bash
sudo passwd -u username
```

---

# Password Policy

Examples

- Minimum length
- Password expiry
- Password history
- Complexity requirements

View password ageing

```bash
chage -l username
```

Set password expiry

```bash
sudo chage -M 90 username
```

---

# SSH Security

SSH configuration file

```
/etc/ssh/sshd_config
```

Restart SSH service

```bash
sudo systemctl restart sshd
```

Common security settings

Disable root login

```
PermitRootLogin no
```

Disable password authentication (when SSH keys are configured)

```
PasswordAuthentication no
```

Change default port (optional)

```
Port 2222
```

---

# SSH Keys

Generate SSH key pair

```bash
ssh-keygen
```

Copy public key to remote server

```bash
ssh-copy-id user@server
```

Login using key

```bash
ssh user@server
```

---

# Firewall

View firewall status

```bash
sudo firewall-cmd --state
```

List active rules

```bash
sudo firewall-cmd --list-all
```

Allow SSH

```bash
sudo firewall-cmd --add-service=ssh --permanent
```

Allow HTTP

```bash
sudo firewall-cmd --add-service=http --permanent
```

Reload firewall

```bash
sudo firewall-cmd --reload
```

---

# SELinux

Check status

```bash
getenforce
```

Possible modes

- Enforcing
- Permissive
- Disabled

View detailed status

```bash
sestatus
```

---

# File Security

Find files with SUID

```bash
find / -perm -4000
```

Find world-writable files

```bash
find / -type f -perm -002
```

Find files owned by a specific user

```bash
find /home -user rohit
```

---

# File Integrity

Calculate checksum

```bash
sha256sum file.txt
```

Verify checksum

```bash
sha256sum -c checksum.txt
```

---

# System Updates

Update installed packages

```bash
sudo yum update
```

or

```bash
sudo dnf update
```

Keeping systems updated reduces known security vulnerabilities.

---

# Security Monitoring

View login history

```bash
last
```

Current logged-in users

```bash
who
```

Failed login attempts

```bash
lastb
```

Running services

```bash
systemctl list-units --type=service
```

---

# Real World Example

A new production Linux server is deployed.

Security checklist:

1. Create non-root administrator.
2. Configure sudo access.
3. Disable direct root SSH login.
4. Configure SSH key authentication.
5. Enable firewall.
6. Install security updates.
7. Verify SELinux status.
8. Review running services.
9. Remove unused packages.
10. Schedule regular backups.

---

# Best Practices

- Never work as root unless necessary.
- Use SSH keys instead of passwords.
- Apply security updates regularly.
- Follow the principle of least privilege.
- Review logs periodically.
- Disable unused services.
- Back up important data.
- Audit permissions regularly.

---

# Common Mistakes

❌ Using the root account for daily administration.

❌ Leaving unused ports open.

❌ Disabling the firewall without justification.

❌ Setting permissions to `777`.

❌ Ignoring security updates.

---

# Interview Questions

1. What is the difference between authentication and authorization?
2. What is SELinux?
3. How do you secure SSH?
4. Why should root login be disabled?
5. What is the principle of least privilege?
6. How do you check failed login attempts?
7. What is the purpose of `/etc/shadow`?
8. Why should you avoid `chmod 777`?
9. How do SSH keys improve security?
10. What security checks do you perform on a new Linux server?

---

# Hands-on Lab

- Create a new user with sudo privileges.
- Generate an SSH key pair.
- Configure SSH key-based authentication.
- Disable root SSH login in a test environment.
- Enable the firewall and allow only SSH and HTTP.
- Check SELinux status.
- Find SUID and world-writable files.
- Review login history using `last`.
- Verify file integrity using `sha256sum`.