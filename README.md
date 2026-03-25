# jv — Jira Viewer for the Terminal

A wrapper around [`jira-cli`](https://github.com/ankitpokhrel/jira-cli) that actually shows you everything about a ticket: description, **custom fields** (Current Behavior, Expected Behavior, etc.), and **all comments**.

The built-in `jira issue view` ignores custom fields entirely and only shows 1 comment. `jv` fixes that.

## Example

```
$ jv PROJ-42

PROJ-42  Login page returns 500 on expired sessions
─────────────────────────────────────────────────
Status: In Progress  │  Priority: High  │  Type: Bug
Assignee: Jane Smith  │  Reporter: Alex Johnson
Parent: PROJ-10 – User Authentication

Description
When a session token expires, the login page throws a 500
instead of redirecting to the sign-in form.

Expected Behavior
Expired sessions should redirect to /login with a flash message.

Current Behavior
The server returns a 500 Internal Server Error.

─────────────────────────────────────────────────
2 Comments

Jane Smith  2026-03-20
Traced it to the session middleware — it tries to deserialize
the expired token instead of catching the error.

Alex Johnson  2026-03-21
Confirmed this also affects the mobile app's OAuth flow.
```

## Prerequisites

| Dependency | Install |
|---|---|
| [jira-cli](https://github.com/ankitpokhrel/jira-cli) | `brew install ankitpokhrel/jira-cli/jira-cli` |
| [jq](https://jqlang.github.io/jq/) | `brew install jq` |

`jira-cli` must be configured first (`jira init`). `jv` reads the field mappings from its config file at `~/.config/.jira/.config.yml`.

## Install

```bash
git clone <this-repo> ~/path/to/jv
cd ~/path/to/jv
./install.sh
```

The install script symlinks `bin/jv` into `~/.local/bin` and ensures `~/.local/bin` is on your PATH.

### Manual install

```bash
# Copy or symlink the script
cp bin/jv ~/.local/bin/jv
chmod +x ~/.local/bin/jv

# Make sure ~/.local/bin is on your PATH (add to ~/.zprofile or ~/.bashrc)
export PATH="$HOME/.local/bin:$PATH"
```

## How it works

1. Fetches the issue via `jira issue view ISSUE-KEY --raw` (JSON from the Jira REST API)
2. Reads field name mappings from `jira-cli`'s own config (no extra API calls)
3. Renders everything with `jq`: header, core fields, description, custom fields, and all comments
4. Filters out internal/system fields (Rank, Sprint, Development, CHART, etc.)

## Configuration

Set `JIRA_CONFIG_FILE` to override the config path:

```bash
JIRA_CONFIG_FILE=~/custom/config.yml jv AI-131
```

## License

MIT
