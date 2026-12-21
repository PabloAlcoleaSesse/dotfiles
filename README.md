# dotfiles

Global instructions for AI coding agents.

- `CLAUDE.md`: the real file.
- `AGENTS.md`: a link to `CLAUDE.md`.

## Install

Clone the repo to `~/dotfiles`. Then run these commands to link the tools:

```sh
ln -sf ../dotfiles/CLAUDE.md ~/.claude/CLAUDE.md
ln -sf ../dotfiles/AGENTS.md ~/.codex/AGENTS.md
ln -sf ../../dotfiles/AGENTS.md ~/.config/opencode/AGENTS.md
ln -sf ../dotfiles/AGENTS.md ~/.gemini/AGENTS.md
```
