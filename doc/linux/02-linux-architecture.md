# Linux Architecture

## Objective

Understand the internal architecture of Linux and how user commands interact with hardware.

---

# What is Linux Architecture?

Linux architecture describes how different layers of the operating system work together to execute user requests.

```
+---------------------------+
|         User              |
+---------------------------+
             |
             v
+---------------------------+
|     Application Layer     |
| (Chrome, Java, Python)    |
+---------------------------+
             |
             v
+---------------------------+
|          Shell            |
| (bash, sh, zsh)           |
+---------------------------+
             |
             v
+---------------------------+
|         Kernel            |
+---------------------------+
             |
             v
+---------------------------+
|        Hardware           |
| CPU | RAM | Disk | NIC    |
+---------------------------+
```

---

## Components

### 1. Hardware

Physical devices like:

- CPU
- Memory
- Hard Disk
- Keyboard
- Network Card

---

### 2. Kernel

The kernel is the core of the Linux operating system.

Responsibilities:

- Process Management
- Memory Management
- Device Management
- File System Management
- Network Management

The kernel communicates directly with the hardware.

---

### 3. Shell

The shell acts as an interpreter between the user and the kernel.

Examples:

- Bash
- Sh
- Ksh
- Zsh

Example:

```bash
ls -l
```

The shell interprets the command and sends it to the kernel.

---

### 4. Applications

Examples:

- Java
- Docker
- Nginx
- Chrome
- MySQL

Applications request services from the kernel through system calls.

---

## How a Command Works

Example:

```bash
cat file.txt
```

Flow:

User

↓

Shell

↓

Kernel

↓

Disk

↓

Kernel

↓

Shell

↓

User

---

## What are System Calls?

System calls allow applications to request services from the kernel.

Examples:

- open()
- read()
- write()
- fork()
- exec()

---

## Real World Example

A user accesses a Spring Boot application.

Browser

↓

Nginx

↓

Tomcat

↓

Java Application

↓

Linux Kernel

↓

CPU + Memory + Disk

---

## Interview Questions

### What is Linux Architecture?

Linux architecture is a layered structure consisting of Hardware, Kernel, Shell, and Applications.

---

### What is the Kernel?

The kernel is the core component that manages system resources and hardware communication.

---

### Difference between Kernel and Shell?

| Kernel | Shell |
|---------|-------|
| Core of OS | Command Interpreter |
| Direct hardware access | User interface |
| Manages CPU & Memory | Executes user commands |

---

## Summary

- Kernel is the heart of Linux.
- Shell interprets commands.
- Applications use system calls.
- Kernel interacts with hardware.