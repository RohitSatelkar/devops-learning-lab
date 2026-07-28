# Linux Package Management

## Objective

Understand how software packages are installed, updated, removed, and managed in Linux using package managers.

---

# What is Package Management?

Package management is the process of installing, updating, removing, and maintaining software packages.

A package contains:

- Executable files
- Configuration files
- Libraries
- Documentation

---

# Common Package Managers

| Distribution | Package Manager | Package Format |
|--------------|----------------|----------------|
| RHEL / Oracle Linux / CentOS | yum / dnf | .rpm |
| Ubuntu / Debian | apt | .deb |
| SUSE | zypper | .rpm |

---

# RPM (Red Hat Package Manager)

RPM is used to install and manage `.rpm` packages.

## Install Package

```bash
rpm -ivh package.rpm
```

Options:

- i = Install
- v = Verbose
- h = Progress

---

## Upgrade Package

```bash
rpm -Uvh package.rpm
```

---

## Remove Package

```bash
rpm -e package-name
```

---

## Query Installed Package

```bash
rpm -q nginx
```

---

## List All Installed Packages

```bash
rpm -qa
```

---

# YUM

YUM resolves dependencies automatically.

## Install Package

```bash
sudo yum install nginx
```

---

## Remove Package

```bash
sudo yum remove nginx
```

---

## Update Package

```bash
sudo yum update nginx
```

---

## Update Entire System

```bash
sudo yum update
```

---

## Search Package

```bash
yum search docker
```

---

## Package Information

```bash
yum info docker
```

---

## List Installed Packages

```bash
yum list installed
```

---

## Check Available Updates

```bash
yum check-update
```

---

# DNF

DNF replaces YUM in newer RHEL and Oracle Linux versions.

Commands remain almost identical.

```bash
dnf install nginx

dnf update

dnf remove nginx
```

---

# APT (Ubuntu/Debian)

Update repository

```bash
sudo apt update
```

Install package

```bash
sudo apt install nginx
```

Upgrade packages

```bash
sudo apt upgrade
```

Remove package

```bash
sudo apt remove nginx
```

---

# Repository

A repository is a central location where packages are stored.

View repositories

```bash
yum repolist
```

---

# Package Dependencies

Some packages require additional libraries.

YUM/DNF automatically installs dependencies.

RPM does not.

---

# Verify Installed Package

```bash
rpm -V nginx
```

---

# View Package Files

```bash
rpm -ql nginx
```

---

# Real World Example

Install Nginx

```bash
sudo yum install nginx

sudo systemctl enable nginx

sudo systemctl start nginx

systemctl status nginx
```

---

# Best Practices

- Always update repositories before installing.
- Use YUM/DNF instead of RPM whenever possible.
- Remove unused packages.
- Keep production servers updated after proper testing.

---

# Common Mistakes

❌ Installing packages directly with RPM without checking dependencies.

❌ Updating production systems without testing.

❌ Mixing repositories.

---

# Interview Questions

1. What is RPM?
2. Difference between RPM and YUM?
3. Difference between YUM and DNF?
4. What is a repository?
5. What are package dependencies?
6. How do you list installed packages?
7. How do you update a package?
8. Which package manager is used in Oracle Linux?
9. Difference between install and update?
10. How do you verify package integrity?

---

# Hands-on Lab

- Install nginx.
- Check package version.
- List installed files.
- Remove nginx.
- Install docker using YUM or DNF.