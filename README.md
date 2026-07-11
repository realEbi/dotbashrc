# dotbashrc

Shared bash config for personal laptop and work laptop.

## Layout

```
.
├── bashrc                  # loader — symlinked to ~/.bashrc
├── bash/
│   ├── common.sh            # identical on every machine (history, prompt, TZ, base PATH)
│   └── tools.sh             # tool-specific config, guarded by `command -v` / `[ -d ]`
├── bashrc.local.example     # template for machine-only secrets/overrides
├── install.sh
└── .gitignore                # excludes *.local so secrets never get committed
```

## How it works

- `common.sh` and `tools.sh` are the same file on both machines and are the
  only things tracked in git.
- `tools.sh` never assumes a tool is installed — every block checks first
  (`command -v kubectl`, `[ -d /usr/local/go/bin ]`, etc). So the same file
  works whether you're on the fully-loaded laptop or a leaner machine that's
  missing some tools. Install a new tool later and it just activates next
  login — no config edit required.
- Anything genuinely machine-specific (work proxy, internal registry,
  tokens) goes in `~/.bashrc.local`, which is **not** version controlled.
  It's sourced last, so it can also override anything above it if needed.

## Setup on a new machine

```bash
git clone https://github.com/realEbi/dotbashrc.git ~/.dotbashrc
cd ~/.dotbashrc
./install.sh
source ~/.bashrc
```

`install.sh` will:

1. Back up any existing `~/.bashrc` to `~/.bashrc.pre-dotbashrc.bak`
2. Symlink `~/.bashrc` -> `~/.dotbashrc/bashrc`
3. Create `~/.bashrc.local` from the example template if it doesn't exist

## Adding new shared config

Edit `bash/common.sh` (always-on) or `bash/tools.sh` (guard it with
`command -v`/`[ -d ]` first), commit, then `git pull` on the other machine.

## Adding machine-only config

Edit `~/.bashrc.local` directly on that machine. It never gets committed.
