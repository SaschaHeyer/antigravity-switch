<div align="center">

# antigravity-switch

**Run your work and personal Google Antigravity accounts side by side.**

One Mac. Several Antigravity logins. No more signing out and back in.

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![macOS](https://img.shields.io/badge/macOS-supported-brightgreen.svg)]()

</div>

---

## Prefer a Mac app?

**[Switch for Antigravity](https://antigravityswitch.dev)** does all of this with one click: every account in its own
**Antigravity window** and in your terminal, all open at once, from the app or the menu bar, with a green dot for
what's running. $9.99 once, no subscription. It uses the same profiles as this CLI, so you can use both.

---

## The problem

The Antigravity CLI (`agy`) and the Antigravity app keep one Google sign-in per Mac. If you have a work account
(Google Workspace or Gemini Enterprise) and a personal one, you sign out and back in every time you switch, and
conversations, settings and quota get mixed up.

## The fix

Antigravity keeps everything under your home folder: `~/.gemini` for its state and the macOS keychain for the
sign-in. antigravity-switch gives every account its own home folder and opens `agy` or the app with it:

```bash
antigravity-switch create work     # ~/.antigravity-switch/work
antigravity-switch work            # agy with the work account (it asks you to sign in once)
antigravity-switch app work        # the Antigravity app, in its own window, on the work account
agy                                # your normal account, untouched
```

All of them can run at the same time.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/SaschaHeyer/antigravity-switch/main/install.sh | bash
```

It installs one bash script to `~/.local/bin`. You need the [Antigravity CLI](https://antigravity.google) itself,
and for `app` the Antigravity app in `/Applications`. Uninstall: `... | bash -s uninstall` (your profiles stay).

## Commands

| Command | What it does |
|---|---|
| `antigravity-switch` | lists your profiles and lets you pick one to open |
| `antigravity-switch <name> [args]` | opens `agy` for that profile; extra arguments go to `agy` |
| `antigravity-switch create <name>` | a new profile in `~/.antigravity-switch/<name>`, plus an `agy-<name>` alias in `~/.zshrc` |
| `antigravity-switch app <name>` | opens the **Antigravity app** on that profile, in its own window |
| `antigravity-switch ide <name>` | the same for the older Antigravity IDE |
| `antigravity-switch list` | every profile with its account email and plan |
| `antigravity-switch status <name>` | signed in or not (exit code 0 when signed in, 3 when not) |
| `antigravity-switch remove <name>` | removes the profile folder and its alias (asks first) |
| `antigravity-switch env <name>` | prints `export HOME=…` for scripts |

`main` always means your normal home and `~/.gemini`.

### Shared setup

By default a new profile shares `GEMINI.md`, skills, MCP servers (`mcp_config.json`), plugins and hooks with your main
account through symlinks, so you set things up once. Only the sign-in, conversations and settings are separate. For
a client that needs its own setup: `antigravity-switch create acme --no-share`.

### Signing in a second account

agy signs in through your browser, and the browser is still signed in to the account you used last. Pick the
other account in Google's account chooser, or finish the sign-in in a **private window**.

## How it works

`agy` has no setting for where it keeps its state, but it follows `HOME`. A profile is a home folder of its own:

- `.gemini/` is the profile's own: sign-in fallback file, conversations, brain, settings.
- Everything else in your real home (`.gitconfig`, `.ssh`, `.config`, `.zshrc`, your projects) is linked in, so
  git, gh, gcloud and your shell work the same inside Antigravity. New files in your home are linked on the next start.
- `Library/` is a folder of its own with its own `Keychains`, `Application Support/Antigravity`, `Caches` and `Logs`;
  the rest of `~/Library` is linked.
- The sign-in goes to a small keychain inside the profile (empty password, like a file only you can read), not to
  your login keychain, where two profiles would overwrite each other. Your login keychain comes second in the
  profile's search list, so gh and git still find their passwords.
- The Antigravity app is started as a second instance with `HOME` set to the profile and its own `--user-data-dir`,
  so its window, language server and sign-in belong to that profile.

Nothing in your real `~/.gemini` or login keychain is moved, changed or deleted.

## FAQ

**Is this allowed?** It's for people with more than one real account, for example one from work and one of their own.
It doesn't share or create accounts; it only starts Antigravity with a different home folder.

**Does it send anything anywhere?** No. It's a bash script. `list` reads the email and plan that agy saved next to
its token, locally.

**Linux or Windows?** Not yet. The keychain part is macOS only.

## License

MIT. Not affiliated with Google. Google and Antigravity are trademarks of Google LLC.
