# Terminal basics on Windows with Git Bash

I can click through folders, but a command makes the same action easier to repeat. This is my first terminal practice from the course, using the actual Git Bash installation on my Windows computer.

## What is running what?

- The **terminal** is the window where I type and read output.
- **Bash** is the shell interpreting the commands.
- **Git** tracks changes to files. Git Bash includes Bash and useful command-line tools on Windows; it is not the GitHub website.
- PowerShell is another shell. Similar-looking commands do not guarantee identical behavior.

Git Bash was already installed, so I opened it instead of reinstalling it. From scratch on another Windows PC, use the official [Git for Windows](https://gitforwindows.org/) installer, open Git Bash, and check `bash --version` and `git --version`. Windows Terminal can also host a Bash profile; it is optional for these exercises.

## Finding my way

| Command | Meaning |
| --- | --- |
| `pwd` | Print the current working directory |
| `ls`, `ls -a` | List visible entries, then include dot files |
| `cd folder`, `cd ..` | Enter a folder, then move to its parent |
| `cd ~` | Return to the home directory |
| `mkdir folder` | Make a directory |
| `touch file.txt` | Create a missing file, or update an existing file's timestamps |
| `cat file.txt`, `head -n 1 file.txt` | Read all of a file, or just its first line |
| `echo "text" > file.txt` | Write text, replacing existing contents |
| `echo "more" >> file.txt` | Append text |
| `rm file.txt`, `rmdir empty-folder` | Remove a file, or an empty directory |
| `ls --help` | Check options in Git Bash's GNU tools |

The structure is `command [options] [arguments]`. In `head -n 1 notes.txt`, `-n 1` chooses the number of lines and `notes.txt` is the target. A relative path starts from where I am; an absolute path names a location from the filesystem root. Git Bash commonly represents the Windows C drive as `/c/`. I quote paths with spaces.

The course also demonstrates recursive removal. I only practised deleting files created for the exercise and then removing their empty folder; the supplied script does not recursively delete anything. `rm` does not send files to the Windows Recycle Bin. `>` can also destroy previous file contents, so I use it only on practice files here.

## My repeatable exercise

From the repository root in Git Bash:

```bash
bash terminal/practice.sh
```

The script creates a fresh temporary directory and prints each command with its real output. It checks the two lines written with `>` and `>>`, removes its own scratch file and empty folder, then verifies that they are gone. The committed [session log](../terminal/session.txt) was captured from Git Bash, not reconstructed by hand.

The Git Bash command-line run is recorded in the session log. A window screenshot is not included because the application-control tool blocked opening the Git Bash window.

For interactive editing, the course introduces `nano file.txt`: Ctrl+O saves, Enter confirms the name, and Ctrl+X exits. In Vim, Escape then `:q!` and Enter exits without saving. Up/down arrows revisit history, Tab helps complete a path, Ctrl+C interrupts a running command, and `clear` clears the visible display rather than deleting files. These are reference notes; the automated session log covers the file commands only.

## Next

The next full course topic is **Local DuckDB**. I have reached its introduction, not completed the installation and cloud-connection lesson. My existing Python-backed notebooks use DuckDB to replay SQL; that does not mean I have finished the later bootcamp chapters.

Source: original English summaries of Luke Barousse's [course transcript](https://www.youtube.com/watch?v=ol9_NnC9-cc), terminal introduction. No transcript or slides are redistributed.
