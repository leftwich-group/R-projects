# AI use log

Group policy requires recording AI use. Each line takes the group's form:
date; tool and model; task; what was retained or changed.

How this file works:

- Claude Code appends one line at the end of each task that changed files.
  The line records each changed file's version before and after the task
  (git blob ids), and ends "retained or changed: pending".
- After you commit, Claude settles pending lines at the start of its next
  session by comparing its version with yours: "kept as written", "not
  kept", or "edited by researcher:" with a short description of your
  change. You do not need to fill these in.
- You may add a reason after any line. Claude never writes one.
- Lines from claude.ai chats can be pasted here by hand. They carry no file
  versions and are not settled automatically.

Examples (delete once there are real entries):

    2026-12-10; Claude Code, <model>; drafted scripts/02_clean.R; scripts/02_clean.R new→b77e310; retained or changed: pending
    2026-12-10; Claude Code, <model>; drafted scripts/02_clean.R; scripts/02_clean.R new→b77e310; retained or changed: edited by researcher: threshold changed from 5 to 3

## Log

