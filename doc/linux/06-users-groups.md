# Linux Users and Groups

## Objective

Understand user and group management in Linux.

---

# Types of Users

### Root User

Superuser with complete system access.

UID = 0

---

### Normal User

Regular login user.

---

### System User

Used by services like nginx and mysql.

---

# Important Files

```
/etc/passwd

/etc/shadow

/etc/group
```

---

## User Commands

Create user

```bash
useradd rohit
```

Set password

```bash
passwd rohit
```

Delete user

```bash
userdel rohit
```

Modify user

```bash
usermod
```

---

## Group Commands

Create group

```bash
groupadd devops
```

Delete group

```bash
groupdel devops
```

Add user to group

```bash
usermod -aG devops rohit
```

---

## Check Current User

```bash
whoami
```

---

## Check User ID

```bash
id
```

---

## View Logged-in Users

```bash
who

w
```

---

## Sudo

Execute command with root privileges.

```bash
sudo yum update
```

---

## Real World Example

Create a deployment user.

```bash
useradd deploy

passwd deploy

usermod -aG wheel deploy
```

---

## Interview Questions

Difference between root and normal user?

What is UID?

Purpose of /etc/passwd?

Purpose of /etc/shadow?

Difference between useradd and adduser?
