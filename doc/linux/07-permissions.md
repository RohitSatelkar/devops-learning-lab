# Linux File Permissions

## Objective

Understand Linux file permissions, ownership, special permissions, and Access Control Lists (ACLs).

---

# What are File Permissions?

Linux uses permissions to control who can read, write, or execute files and directories.

Each file has:

- Owner (User)
- Group
- Others

Example:

```bash
-rwxr-xr--
```

---

# Permission Types

| Symbol | Meaning |
|--------|---------|
| r | Read |
| w | Write |
| x | Execute |
| - | No Permission |

---

# Permission Representation

Example:

```bash
-rwxr-xr-x
```

Breakdown:

```
- rwx r-x r-x
  │   │    │
  │   │    └── Others
  │   └────── Group
  └────────── Owner
```

---

# Numeric (Octal) Permissions

| Permission | Value |
|------------|-------|
| Read | 4 |
| Write | 2 |
| Execute | 1 |

Examples:

| Permission | Octal |
|------------|-------|
| rwx | 7 |
| rw- | 6 |
| r-x | 5 |
| r-- | 4 |

Example:

```bash
chmod 755 file.sh
```

---

# chmod

Change permissions.

```bash
chmod 755 file.sh

chmod u+x file.sh

chmod g-w file.sh
```

---

# chown

Change owner.

```bash
chown rohit file.txt
```

---

# chgrp

Change group.

```bash
chgrp devops file.txt
```

---

# Directory Permissions

Read

- View file names

Write

- Create/Delete files

Execute

- Enter the directory

---

# Special Permissions

## SUID

Runs a program with owner's permissions.

```bash
chmod 4755 file
```

---

## SGID

Runs with group permissions.

```bash
chmod 2755 directory
```

---

## Sticky Bit

Only file owner can delete files.

Example:

```
/tmp
```

```bash
chmod 1777 /shared
```

---

# ACL

Provides additional permissions beyond owner/group/others.

View ACL

```bash
getfacl file.txt
```

Set ACL

```bash
setfacl -m u:john:rwx file.txt
```

---

# Real World Example

Deployment user requires write access without changing ownership.

Use ACL instead of making everyone writable.

---

# Interview Questions

1. Difference between chmod and chown?
2. What is SUID?
3. What is Sticky Bit?
4. Explain 755 and 777.
5. Difference between symbolic and octal permissions?

---

# Hands-on Lab

- Create three users.
- Create one shared directory.
- Assign permissions.
- Test access.
- Configure ACL.