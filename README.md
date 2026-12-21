# Neal's Dotfiles

My configs at any given time live here, to make migrating to a new machine easier. They're public so you can take advantage if you like.

I don't include scripts to automatically set configs on a new machine, because I find walking through them, re-evaluating the value of each tool, and getting the latest versions to be a useful exercise.


## Tools
This repo contains configurations for:

* [Neovim](https://neovim.io/)
* [Oh My ZSH](https://github.com/ohmyzsh/ohmyzsh)
* [Prettier](https://prettier.io/)
* [Zsh](https://www.zsh.org/)
* [Agent Skills](#skills)

The configurations tend to be pretty minimal. Mostly colors, aliases, and creature comforts. I'm not a big plugin-maxxer.


## Layout

### Dotfiles (nvim, zsh, etc.)
There is a directory corresponding to each tool, with configurations set up.

### Scripts
There is also a `scripts/` directory containing a convenient script to keep packages updated and cleaned. I run it ~daily, and it is appropriately called `daily`. It works with dnf (redhat) and my mac tooling. Pass `--speak` to have it announce each step out loud. Everything else here *should* be sufficiently abstracted to be OS-independent.

### Skills
The `skills/` directory contains skills that I've written by hand for coding agents like [Claude Code](https://claude.com/claude-code) and [OpenCode](https://opencode.ai/).

* `reflect-and-learn`: how an agent should turn what happened in a session into new or updated skills and memories.
* `write-code-like-neal`: my code style guide, with language-specific references.

### Env
The file `oh-my-zsh/custom/env.zsh` is `.gitignore`'d, so that machine-specific preferences have a place to live. Things like machine secrets, or invocations of scripts living at different paths, can reside here. For example, `.zshrc` needs to find `brew`, which isn't on the default `PATH` on Linux:

```bash
export PATH=$PATH:/home/linuxbrew/.linuxbrew/bin
```


## Setup
While I'd encourage looking at the setup for each tool and adopting the pieces you want...fully adopting all of the configs is easy, as this is how I keep everything git-tracked.

First, make sure the tools are installed. Beyond the ones listed above, the configs expect:

* [Homebrew](https://brew.sh/), [Rust](https://rustup.rs/) and [Volta](https://volta.sh/) for the shell. Zinit installs itself the first time a shell starts.
* `gopls`, `lua-language-server`, `ruff`, `rust-analyzer` and Typescript 7 (per project or global) as Neovim language servers.
* `gofmt`, `ruff`, `rustfmt`, `stylua` and `prettier` (per project, or else via `npx`) to format on save in Neovim.
* [ripgrep](https://github.com/BurntSushi/ripgrep) for live grep in Neovim.

Then create `oh-my-zsh/custom/env.zsh` if the machine needs one (see [Env](#env)), and run something like the following from the root of this repo:

```bash
# Each step preserves a backup of your original config, and links this repo's content to the location.
# It's fine if a backup step complains that a file doesn't exist.

mkdir -p ~/.config
mv ~/.config/nvim ~/.config/nvim.bak
ln -s "$(pwd)/nvim" ~/.config/nvim

mv ~/.oh-my-zsh/custom ~/.oh-my-zsh/custom.bak
mkdir ~/.oh-my-zsh/custom
for file in "$(pwd)"/oh-my-zsh/custom/*; do
    ln -s "$file" ~/.oh-my-zsh/custom/
done

mkdir ~/.zsh_backups
mv ~/.zshenv ~/.zshrc ~/.zsh_backups
ln -s "$(pwd)/zsh/.zshenv" ~/.zshenv
ln -s "$(pwd)/zsh/.zshrc" ~/.zshrc

# Prettier defaults for any project in the home directory without its own Prettier config
mv ~/.prettierrc ~/.prettierrc.bak
ln -s "$(pwd)/prettier/.prettierrc" ~/.prettierrc

# This will put the `daily` script in an executable path
sudo ln -s "$(pwd)/scripts/daily" /usr/local/bin/daily

# Make the skills available to Claude Code
mkdir -p ~/.claude/skills
for skill in "$(pwd)"/skills/*; do
    ln -s "$skill" ~/.claude/skills/
done
```

For OpenCode, point to the skills directory in `~/.config/opencode/opencode.jsonc` rather than linking each skill:

```jsonc
{
  "skills": ["~/path/to/dotfiles/skills"]
}
```

## Notes

* The order of ZSH file loading is `.zshenv` -> `.zprofile` (login shells) -> `.zshrc` (interactive shells) -> `.zlogin` (login shells).
* The Nvim package manager I use is the builtin VimPack. I tried Lazy.nvim, and I imagine the async triggers etc. are worth it if you are very plugin-heavy. I have found VimPack to be very clean and simple.
* `~/.oh-my-zsh` is a git repo of the OMZ framework, and `custom/` is the gitignored path where all user-defined content goes.
