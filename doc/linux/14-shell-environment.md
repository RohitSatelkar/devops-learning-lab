# Linux Shell and Environment

## Objective

Understand the Linux shell, environment variables, shell configuration files, aliases, command history, and input/output redirection.

---

# What is a Shell?

A shell is a command-line interpreter that acts as an interface between the user and the Linux kernel.

The shell reads user commands, interprets them, and requests the kernel to execute them.

Examples of shells:

- Bash (Bourne Again Shell)
- sh (Bourne Shell)
- ksh (Korn Shell)
- zsh (Z Shell)
- csh (C Shell)

---

# Check Current Shell

```bash
echo $SHELL
```

Example Output

```
/bin/bash
```

---

# View Available Shells

```bash
cat /etc/shells
```

---

# Change Default Shell

```bash
chsh -s /bin/bash
```

---

# Environment Variables

Environment variables store configuration values used by the shell and applications.

Common variables:

| Variable | Description |
|----------|-------------|
| PATH | Command search path |
| HOME | User home directory |
| USER | Current user |
| HOSTNAME | System hostname |
| PWD | Present working directory |
| SHELL | Current shell |
| LOGNAME | Login username |

---

# Display Environment Variables

Display all

```bash
printenv
```

or

```bash
env
```

Display one variable

```bash
echo $HOME
```

---

# Create Environment Variable

Temporary

```bash
export PROJECT=DevOps
```

Verify

```bash
echo $PROJECT
```

---

# PATH Variable

PATH tells Linux where to search for executable commands.

View PATH

```bash
echo $PATH
```

Add a directory temporarily

```bash
export PATH=$PATH:/home/rohit/scripts
```

---

# Shell Configuration Files

| File | Purpose |
|------|---------|
| ~/.bashrc | User shell configuration |
| ~/.bash_profile | Login shell configuration |
| ~/.profile | User login configuration |
| /etc/profile | System-wide profile |
| /etc/bashrc | System-wide bash configuration (distribution dependent) |

Reload configuration

```bash
source ~/.bashrc
```

---

# Aliases

Aliases create shortcuts for commands.

Create alias

```bash
alias ll='ls -la'
```

Use

```bash
ll
```

List aliases

```bash
alias
```

Remove alias

```bash
unalias ll
```

---

# Command History

View history

```bash
history
```

Run previous command

```bash
!!
```

Run command number 120

```bash
!120
```

Search history

```bash
history | grep ssh
```

History file

```
~/.bash_history
```

---

# Input and Output Redirection

Overwrite output

```bash
ls > files.txt
```

Append output

```bash
ls >> files.txt
```

Read input

```bash
sort < names.txt
```

Redirect errors

```bash
command 2> error.log
```

Redirect output and errors

```bash
command > output.log 2>&1
```

Discard output

```bash
command > /dev/null 2>&1
```

---

# Pipes

Use output of one command as input to another.

```bash
ps -ef | grep java
```

Example

```bash
df -h | grep "/"
```

---

# Command Substitution

```bash
DATE=$(date)

echo $DATE
```

---

# Real World Example

Add a custom scripts directory to PATH

```bash
export PATH=$PATH:/opt/scripts
```

Now scripts inside `/opt/scripts` can be executed without specifying the full path.

---

# Best Practices

- Store permanent aliases in `.bashrc`.
- Use meaningful environment variable names.
- Reload shell configuration using `source`.
- Keep PATH clean and organised.
- Avoid modifying system-wide configuration unless necessary.

---

# Common Mistakes

❌ Forgetting to run `source ~/.bashrc`

❌ Overwriting PATH accidentally

Example (Incorrect)

```bash
export PATH=/home/scripts
```

Correct

```bash
export PATH=$PATH:/home/scripts
```

---

# Interview Questions

1. What is a shell?
2. Difference between Kernel and Shell?
3. What is PATH?
4. Difference between `.bashrc` and `.bash_profile`?
5. What is an environment variable?
6. Difference between `>` and `>>`?
7. What is `/dev/null`?
8. What is command substitution?
9. What is an alias?
10. How do you reload `.bashrc`?

---

# Hands-on Lab

- Create three aliases.
- Create a custom environment variable.
- Add a directory to PATH.
- Redirect command output to a file.
- Redirect errors to a log file.
- Use pipes to filter Java processes.