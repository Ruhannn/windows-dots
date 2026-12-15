# My Windows shell

My Nushell setup. The prompt shows the current directory and Git branch, plus how long the last command took if it ran for at least a second. Once I hit Enter, the prompt shrinks to a single glyph so the scrollback is mostly commands and output.

## Install

Install Nushell, Carapace, zoxide, and Git. Put them on `PATH` and pick a Nerd Font in your terminal so the prompt glyph renders.

Run this in Nushell to find the config directory:

```nu
$nu.config-path | path dirname
```

Back up your `config.nu` and `env.nu`, then copy the contents of [`shell/`](shell/) into that directory. Keep `nu/` next to `config.nu` and `env.nu`. Restart Nushell; it writes `~/.zoxide.nu` and caches the Carapace init script on startup.

## At the prompt

Completions match fuzzily and ignore case. `z <directory>` jumps to places you’ve visited. `h` shows the last 5,000 history entries at most; Nushell saves them to SQLite on Enter and shares them across sessions.

- `Ctrl+Right` accepts the next word of a history suggestion or moves forward a word.
- `Alt+S` adds or removes `sudo ` at the start of the line. On an empty line, it recalls the last command with `sudo ` prepended.
- `Ctrl+L` clears the screen and resets the blank line above the prompt.

| Shortcut | What it does |
| --- | --- |
| `i`, `s`, `u` / `r` | Install, search, or uninstall with WinGet. |
| `gc`, `pull [remote]`, `push [remote]` | Clone, pull with rebase, or push. Pull and push use the current branch and default to `origin`. |
| `c [message]`, `cpush [message]` | Stage the whole repo and commit. `cpush` then pulls and pushes. The default message is `Commit`. |
| `ghs [user] [--noreply]` | Show GitHub CLI auth status, or switch accounts and update your global Git name and email. |
| `ytm <url>`, `ytv <url>` | Save MP3 audio or MP4 video under `~/main/Video/Youtube/`, in `audio/` or `video/`. Needs `yt-dlp` and FFmpeg. |
| `tree`, `gitls`, `b`, `bx`, `wr` | Run `eza` in tree mode, `serie`, `bun`, `bunx --bun`, or `wrangler`. |

`cp` and `mv` ask before overwriting. `dskill` tries to remove every container, image, and volume in the active Docker context, then prunes unused networks. Don’t run it if there’s anything there you want to keep.

## Where to edit

[`shell/config.nu`](shell/config.nu) sets up history and completions. [`shell/env.nu`](shell/env.nu) sets the Windows home path and initializes Carapace and zoxide. In [`shell/nu/`](shell/nu/), `prompt.nu` controls the prompt, `theme.nu` sets the colors, and `keybinding.nu` defines the shortcuts. Shell commands live in `aliases.nu` and `functions.nu`.
