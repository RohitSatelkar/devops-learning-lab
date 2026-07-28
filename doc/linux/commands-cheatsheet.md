# ###Linux Cheat Sheet

---

## Files
```bash
ls -ltr
pwd
find
```
### To changes the word /value in the file ex, change http word to https in script name /home/myscripts
```bash
sed -i 's/http/https/g' /home/myscripts
```
---

## Disk
```bash
df -h
du -sh
```
---

## Memory
```bash
free -m
```

---

## CPU
```bash
top
htop
```
---

## Network
```bash
nslookup
dig
ss -tulnp
ip link
ip addr
ip addr <IP>/subnet dev eth0
/etc/hosts
/etc/resolv.config
route
ip route add ip/subnet via gatewayIP
/etc/network/interfaces
telnet
netstat -an |grep 80 /grep -i LISTEN
```
---

## Services
```bash
systemctl status nginx
sudo systemctl is-active http
```
---

## SSL
for self sign certificate:
```bash
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout app01.key -out app01.crt
```

for genrate CSR:
```bash
sudo openssl req -new -newkey rsa:2048 -nodes -keyout app01.key -out app01.csr
```

To verify if the server is using your certificate, you can run:
```bash
echo | openssl s_client -showcerts -servername app01.com -connect app01:443 2>/dev/null | openssl x509 -inform pem
```
---

## Storage and Partition

```bash
lsblk
```
---

### how to crate the partition

1. To see the block device into the system:
```bash
lsblk
```
2. To create partition ex. creating sda disk partiotion:
```bash 
gdisk /dev/sda
```
to crete new partion :type n 
partition number: 1
first sector:
last sector:
GUID 8300 - linux filesystem
to write the partiotion :type w

after creating the partition we need to add linux file system for this partition.

3. To add filesystem on newly create partition:
```bash
mkfs.ext4 /dev/sda1
```

4. We need to add this file system to mount on directory

```bash
makdir /mnt/data

mount /dev/sda1 /mnt/data
```

5. we can check the partition deatils

```bash
df -hp | grep /dev/sda1
```

6. to make this mount avilable after system reboot , we need to add entry in FSTAB

```bash
echo "/dev/sda1 /mnt/data ext4 rw 0 0" >> /etc/fstab
```
---

## USER and GROUP

```bash
who
whoami
useradd
groupadd
passwd
```
---

## Command Line Interface (CLI) 

To check the command type builtin or binary
```bash
type
```
To check all keyword and builtin 
```bash
compgen -b
compgen -k
```
---
