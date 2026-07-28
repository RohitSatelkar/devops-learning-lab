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

## Issue #003 - CPU Usage 100%

### Description

One or more processes are consuming excessive CPU resources, causing slow application performance and delayed response times.

---

### Symptoms

- Server becomes slow.
- High application response time.
- SSH login is slow.
- Commands take longer to execute.
- Users report application slowness.
- High Load Average.
- CPU utilization close to 100%.

---

### Checks

 Check CPU Usage

```bash
top
```

or

```bash
htop
```

---

 Check Top CPU Consuming Processes

```bash
ps -eo pid,user,%cpu,%mem,cmd --sort=-%cpu | head
```

---

 Check Load Average

```bash
uptime
```

Example

```
load average: 12.30 11.85 10.95
```

---

 Check Running Java Process

```bash
ps -ef | grep java
```

---

 Check Process Details

```bash
top -p PID
```

---

 Check Thread Usage

```bash
top -H -p PID
```

---

 Check System Logs

```bash
journalctl -xe
```

---

### Possible Root Causes

- Infinite loop in application
- High traffic
- Memory swapping
- Large batch job
- Database waiting
- High garbage collection
- Malware
- Too many threads
- Poor application code
- CPU-intensive cron job

---

### Resolution

 Identify Process

```bash
top
```

 Find PID

```bash
ps -ef
```

 Restart Service (if required)

```bash
systemctl restart application
```

 Kill Process (Last Option)

```bash
kill PID
```

Force Kill

```bash
kill -9 PID
```

 Investigate Application Logs

```bash
tail -100 application.log
```

---

### Prevention

- Configure CPU monitoring.
- Set alerts above 80%.
- Optimize application code.
- Tune JVM.
- Schedule batch jobs during off-peak hours.
- Monitor thread count.
- Perform capacity planning.

---

## Issue #004 - Memory Leak / High Memory Usage

### Description

Memory usage continuously increases and is not released, eventually leading to poor performance or OutOfMemoryError.

---

### Symptoms

- Server becomes slow over time.
- Java application crashes.
- OutOfMemoryError in logs.
- Frequent Garbage Collection.
- Swap usage increases.
- Application restart temporarily resolves the issue.
- System may become unresponsive.

---

### Checks

 Check Memory

```bash
free -h
```

---

 Check Memory Usage

```bash
top
```

or

```bash
htop
```

---

 Top Memory Consuming Processes

```bash
ps -eo pid,user,%mem,%cpu,cmd --sort=-%mem | head
```

---

 Check Swap

```bash
swapon --show
```

---

 Check Memory Details

```bash
cat /proc/meminfo
```

---

 Check Java Process

```bash
ps -ef | grep java
```

---

 JVM Heap Information

```bash
jcmd PID GC.heap_info
```

or

```bash
jmap -heap PID
```

---

 Thread Dump

```bash
jstack PID
```

---

 Heap Dump

```bash
jmap -dump:live,format=b,file=heap.hprof PID
```

---

 Monitor Continuously

```bash
vmstat 5
```

---

### Possible Root Causes

- Memory leak in application
- Objects not released
- Large cache
- High number of users
- JVM Heap too small
- Incorrect JVM tuning
- Large file processing
- Database connection leak
- Thread leak

---

### Resolution

 Identify High Memory Process

```bash
top
```

---

 Check JVM Heap

```bash
jcmd PID GC.heap_info
```

---

 Capture Heap Dump

```bash
jmap -dump:live,format=b,file=heap.hprof PID
```

Analyze using tools like Eclipse MAT or VisualVM.

---

 Restart Application

```bash
systemctl restart application
```

Temporary workaround until root cause is fixed.

---

 Tune JVM

Example

```
-Xms4G
-Xmx4G
```

---

 Fix Application Code

Developers should remove memory leaks and release unused objects/resources.

---

### Prevention

- Monitor JVM Heap.
- Enable GC logging.
- Configure memory alerts.
- Perform heap analysis regularly.
- Use connection pools correctly.
- Close database connections.
- Avoid unnecessary object creation.
- Load test before production deployment.

---

