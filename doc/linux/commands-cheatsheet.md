# ###Linux Cheat Sheet

# Files

ls -ltr
pwd
find

# Disk

df -h
du -sh

# Memory

free -m

# CPU

top
htop

# Network

ss -tulnp
ip addr

# Services

systemctl status nginx

# SSL

for self sign certificate:
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout app01.key -out app01.crt

for genrate CSR:
sudo openssl req -new -newkey rsa:2048 -nodes -keyout app01.key -out app01.csr

To verify if the server is using your certificate, you can run:
echo | openssl s_client -showcerts -servername app01.com -connect app01:443 2>/dev/null | openssl x509 -inform pem

