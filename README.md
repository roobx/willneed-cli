# wd

Tiny memory CLI for terminal notes.

## Install

```bash
./install.sh
```

If needed, add this to your shell config (`~/.zshrc` or `~/.bashrc`):

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Usage

```bash
wd "remember this"
wd
wd l
wd s remember
wd a
wd clear
```

## Storage

Default file:

```text
~/.local/share/wd/memory.tsv
```

Override:

- `WD_DATA_DIR`: custom data directory
- `WD_HISTORY_FILE`: custom history file for `wd above`
