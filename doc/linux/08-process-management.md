# Linux Process Management

## Objective

Understand Linux processes, process lifecycle, monitoring, priorities, signals, and job control.

---

# What is a Process?

A process is a running instance of a program.

Example:

When you execute:

```bash
firefox
```

Linux creates a process.

Every process has:

- Process ID (PID)
- Parent Process ID (PPID)
- Owner
- State
- Priority

---

# Process Lifecycle

```
Program

↓

Process Created

↓

Running

↓

Waiting / Sleeping

↓

Running

↓

Terminated
```

---

# Process States

| State | Meaning |
|--------|---------|
| R | Running |
| S | Sleeping |
| D | Uninterruptible Sleep |
| T | Stopped |
| Z | Zombie |

---

# View Running Processes

## ps

Displays currently running processes.

```bash
ps
```

Detailed output

```bash
ps -ef
```

User-oriented format

```bash
ps aux
```

---

## top

Displays real-time system information.

```bash
top
```

Shows

- CPU Usage
- Memory Usage
- Running Processes
- Load Average

---

## htop

Enhanced version of top.

```bash
htop
```

*(Install separately if not available.)*

---

# Find a Process

```bash
pgrep java
```

```bash
pidof sshd
```

---

# Kill a Process

Graceful termination

```bash
kill PID
```

Force termination

```bash
kill -9 PID
```

Kill by process name

```bash
killall java
```

---

# Process Priority

Linux schedules processes using priorities.

View priority

```bash
ps -el
```

Start with custom priority

```bash
nice -n 10 command
```

Change priority

```bash
renice 5 PID
```

Lower nice value = Higher priority.

---

# Foreground Process

Runs in the terminal.

Example

```bash
ping google.com
```

Terminal remains occupied.

---

# Background Process

Runs without occupying the terminal.

```bash
ping google.com &
```

---


# nohup

Runs a process even after logout.

```bash
nohup java -jar app.jar &
```

Output is stored in

```
nohup.out
```

---

# Process Tree

View parent-child relationship.

```bash
pstree
```

---

# Signals

| Signal | Description |
|---------|-------------|
| 1 | HUP |
| 2 | INT |
| 9 | KILL |
| 15 | TERM |
| 18 | CONT |
| 19 | STOP |

---

# Real World Example

Your Spring Boot application becomes unresponsive.

Steps:

1. Find Java PID

```bash
ps -ef | grep java
```

2. Check CPU usage

```bash
top
```

3. Gracefully stop application

```bash
kill PID
```

4. Force stop if required

```bash
kill -9 PID
```

---

# Best Practices

- Use `kill` before `kill -9`
- Monitor CPU and memory regularly
- Avoid unnecessary background processes
- Check parent processes before terminating

---

# Common Mistakes

❌ Using `kill -9` immediately

❌ Killing the wrong PID

❌ Running production applications without `nohup`

---

# Interview Questions

1. What is a process?
2. Difference between a process and a program?
3. Difference between `ps` and `top`?
4. What is a Zombie process?
5. Difference between `kill` and `kill -9`?
6. What is PID?
7. What is PPID?
8. What does `nohup` do?
9. Difference between foreground and background processes?
10. Explain process priorities.

---

# Hands-on Lab

- Start a background process.
- Check PID.
- Stop and resume the process.
- Kill the process gracefully.