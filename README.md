# dotfiles

My config files, linked into `$HOME` with [GNU Stow](https://www.gnu.org/software/stow/).

Each top folder is one Stow package. Inside a package, the paths are the same as under `$HOME`.

| Package    | Files                                                        |
| ---------- | ------------------------------------------------------------ |
| `agents`   | `~/.claude/CLAUDE.md` (the real file), and links to it for Codex, opencode and Gemini |
| `zsh`      | `~/.zshrc`                                                   |
| `git`      | `~/.gitconfig`                                               |
| `starship` | `~/.config/starship.toml`                                    |
| `ghostty`  | `~/.config/ghostty/` (config, shaders, themes). OmniWM generates the `omniwm-*` themes, so they are not in the repo. |

## Install

1. Install Stow: `brew install stow`.
2. Clone the repo to `~/dotfiles`.
3. Link all packages:

   ```sh
   cd ~/dotfiles
   stow agents zsh git starship ghostty
   ```

4. Make `~/.gitconfig.local` with your Git identity. `.gitconfig` loads this file, and it is not in the repo:

   ```ini
   [user]
   	name = Your Name
   	email = you@example.com
   ```

   Put other settings for this machine in it too, for example `[safe] directory = ...`.

`.stowrc` sets `--no-folding`. Do not remove it. Without it, Stow can link a whole folder such as `~/.codex`, and the tools then write their credentials into this repo.

If a file already exists in `$HOME`, Stow stops with a conflict. Move the file away, or run `stow --adopt <package>` to move it into the repo. Then check `git diff`.

## Add a new file

1. Move the file into a package, at its path under `$HOME`. For example: `mv ~/.config/foo/config foo/.config/foo/config`.
2. Run `stow foo`.

## Remove the links

Run `stow -D <package>`. The files stay in the repo.

## Secrets

Do not commit tokens or passwords. Put machine-local settings in files that end in `.local`. `.gitignore` excludes them.
