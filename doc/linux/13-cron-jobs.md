# Linux Cron Jobs and Task Scheduling

## Objective

Learn how to automate repetitive tasks using cron and at commands.

---

# What is a Cron Job?

A cron job is a scheduled task that runs automatically at a specified time.

Examples

- Daily backup
- Log cleanup
- Database export
- Restart services
- Health check scripts

---

# Cron Daemon

The cron service runs in the background and executes scheduled jobs.

Check status

```bash
systemctl status crond
```

Start service

```bash
systemctl start crond
```

Enable at boot

```bash
systemctl enable crond
```

---

# Edit Cron Jobs

Current user

```bash
crontab -e
```

List cron jobs

```bash
crontab -l
```

Remove cron jobs

```bash
crontab -r
```

---

# Cron Format

```
* * * * * command
│ │ │ │ │
│ │ │ │ └── Day of Week (0-7)
│ │ │ └──── Month
│ │ └────── Day of Month
│ └──────── Hour
└────────── Minute
```

---

# Common Examples

Run every minute

```bash
* * * * * /home/user/script.sh
```

Run every day at 2:00 AM

```bash
0 2 * * * /home/user/backup.sh
```

Run every Sunday

```bash
0 1 * * 0 /home/user/cleanup.sh
```

Run every Monday at 9:00 AM

```bash
0 9 * * 1 /home/user/report.sh
```

---

# Cron Logs

View cron logs

```bash
journalctl -u crond
```

or

```bash
grep CRON /var/log/cron
```

*(Location may vary by distribution.)*

---

# at Command

Used for one-time scheduled tasks.

Schedule a task

```bash
at 10:30
```

Example

```bash
echo "System Maintenance" | at 18:00
```

View queued jobs

```bash
atq
```

Remove scheduled job

```bash
atrm JOB_ID
```

---

# Best Practices

- Use absolute paths in scripts.
- Redirect output to log files.
- Test scripts before scheduling.
- Add comments to complex cron jobs.
- Verify cron service is running.

Example

```bash
0 2 * * * /home/devops/backup.sh >> /var/log/backup.log 2>&1
```

---

# Real World Example

Daily Backup

Every night at 2:00 AM

```bash
0 2 * * * /scripts/backup.sh
```

The script

- Compresses application data.
- Stores the backup.
- Removes backups older than 7 days.
- Writes logs.

---

# Common Mistakes

❌ Using relative paths.

❌ Forgetting execute permission.

```bash
chmod +x backup.sh
```

❌ Not checking cron logs.

❌ Assuming cron uses the same environment variables as an interactive shell.

---

# Interview Questions

1. What is cron?
2. Difference between cron and at?
3. Explain the five cron fields.
4. How do you edit cron jobs?
5. How do you view cron jobs?
6. How do you remove a cron job?
7. What is `@reboot`?
8. Where are cron logs stored?
9. Why should absolute paths be used in cron?
10. How do you troubleshoot a cron job that isn't running?

---

# Hands-on Lab

- Create a shell script that writes the current date to a log file.
- Schedule it to run every minute.
- Verify execution by checking the log file.
- Schedule a backup script to run daily at 2:00 AM.
- Use `at` to display a reminder message after 10 minutes.
- View and remove scheduled jobs.