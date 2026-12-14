# Bash Scripting for DevOps

This is my collection of Bash exercises and scripts for everyday DevOps tasks. I practice on Ubuntu and macOS, starting with small shell commands and building up to tasks such as checking disk usage, reading service logs, and scheduling recurring checks.

## What I’ve practiced

| Topic | Hands-on exercise |
| --- | --- |
| Writing and running scripts | Add a Bash shebang, set execute permission, and run a script that reports the current user, directory, and network interfaces. |
| Variables and command output | Reuse a variable in multiple messages and capture the working directory with `$(pwd)`. |
| Arguments and arithmetic | Read a value from `$1`, add integers with `expr`, and compare numbers with `-eq`, `-ne`, and `-gt`. |
| Conditions and file checks | Use `if/else` to check a file before and after creating it. Use `command -v` to check whether a tool is available. |
| Debugging | Use `set -x` to see the values Bash compares, then test both branches around a threshold. |

## Try a script

The [disk usage check](./disk_usage.sh) reads the usage percentage of the filesystem containing the current user’s home directory. From the repository root, pass a whole-number threshold without the percent sign:

```bash
bash disk_usage.sh 80
```

The script prints `high usage` above 80% and `low usage` at or below 80%. To test the boundary on your machine, run `df -h "$HOME"` first. If it reports 60%, try thresholds of 59 and 60 and compare the results.

## Planned exercises

- **File management** — Find files older than a given age and preview which files would be archived.
- **Log analysis** — Count requests, 404 responses, and server errors in an Nginx access log.
- **Log rotation** — Rotate a sample log by size and compress the archived copy.
- **HTTP health checks** — Check an endpoint and distinguish an HTTP error from a connection failure.
- **Scheduled jobs** — Run a check with cron and verify its execution using timestamped output.

I’m following Learn Linux TV’s *Bash Scripting on Linux* series and using these exercises to practice writing and explaining scripts independently.
