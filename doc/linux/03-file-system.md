# Linux File System

## Objective

Understand how Linux organizes files and directories.

---

# What is a File System?

A file system is the method used by Linux to store and organize files.

Everything in Linux is treated as a file.

Examples:

- Files
- Directories
- Devices
- Processes

---

# File System Hierarchy

```
/
├── bin
├── boot
├── dev
├── etc
├── home
├── lib
├── media
├── mnt
├── opt
├── proc
├── root
├── run
├── sbin
├── srv
├── sys
├── tmp
├── usr
└── var
```

---

## Important Directories

### /

Root directory

Parent of all directories.

---

### /bin

Essential user commands.

Examples:

- ls
- cp
- mv
- cat

---

### /boot

Contains bootloader and kernel files.

---

### /etc

Configuration files.

Examples:

```
/etc/passwd
/etc/hosts
/etc/fstab
```

---

### /home

User home directories.

Example:

```
/home/rohit
```

---

### /root

Home directory of the root user.

---

### /var

Variable data.

Contains:

- Logs
- Mail
- Cache

Important:

```
/var/log
```

---

### /tmp

Temporary files.

Automatically cleaned periodically.

---

### /opt

Optional third-party software.

---

### /usr

User applications and libraries.

---

### /dev

Device files.

Example:

```
/dev/sda
```

---

### /proc

Virtual file system containing process information.

---

## Absolute Path

Starts from root.

Example

```
/home/rohit/file.txt
```

---

## Relative Path

Starts from current directory.

Example

```
Documents/file.txt
```

---

## Interview Questions

Why is everything considered a file in Linux?

What is the difference between /home and /root?

What is stored inside /etc?

Why is /var important?
