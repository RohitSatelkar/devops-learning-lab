# MariaDB Installation Lab

VM:
devops-lab

OS:
Ubuntu 24.04

Date:
20-Jun-2026

Steps Performed:

1. Update packages
```bash
sudo apt update
```

2. Install MariaDB
```bash
sudo apt install mariadb-server -y
```
3. Verify service
```bash
systemctl status mariadb
```

4. Secure installation
```bash
mysql_secure_installation
```
Result:
MariaDB installed successfully.

Version:
MariaDB 11.x