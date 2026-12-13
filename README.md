# MacOS Config - Minimal, Simple, Opinionated, Fast 

<img src="https://i.imgur.com/rdkAsQ0.png" />

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply --source ~/.dotfiles sinnrrr
gh auth login   # for the private layer
cz apply        # clones the private repo into ~/.dotfiles/local, then applies both
```

Layout: `home/` is the chezmoi source (`.chezmoiroot`). `~/.dotfiles/local` is a private second source with its own `home/` and `fragments/`. Day to day: `cz diff`, `cz apply`. `cz` runs chezmoi for the public repo, then `czl` (chezmoi for the private repo). For one file, use `chezmoi` or `czl` directly, for example `chezmoi re-add <file>`. For files the apps rewrite (Claude, Hermes, Karabiner), run `cz diff`, edit the fragment by hand (or with a coding agent), then commit.

<details>
<summary>😁 No Neovim</summary>

[**Neovim**](https://neovim.io/) is awesome. I started with [**LunarVim**](https://www.lunarvim.org/), slowly moving to [**LazyVim**](https://www.lazyvim.org/). It’s truly a magnificent experience.

But those breaking changes.. man. Say what you want — lock files, no to updates, . Yet, the hell will still break loose. Your package manager will install unsupported version of dependency or some other shit will show you Murphy’s Law in its best essence.

[**Helix**](https://helix-editor.com/) is **Neovim** but with sane defaults and no config. You can tweak it with TOML, as you should. Neither you or me are code editor developers. You don’t need it as your second job. I believe you should spend this time solving world hunger, treating cancer or launching aircrafts onto mars than your vim plugin breaking changes.
</details>


<details>
<summary>🐟 Fish!</summary>

[**Fish**](https://fishshell.com/) is heavily maintained and one of the mainstream shells. It will live long enough before AI takes over my job. 

It’s mature and seems like its plugin system is dying. But I consider it to be a good sign. That means they’re not needed!

What **Fish** is good for is — you guessed it right - sane defaults! 

I used zsh with [**powerlevel10k**](https://github.com/romkatv/powerlevel10k) and [**zinit**](https://github.com/zdharma-continuum/zinit). Using these 3 now requires you to know about p10k caching, how zsh plugins system works, zinit icing, plugins, etc.

**Fish** is just fish. Install it and use — no config needed. It’s good already. Wanna run POSIX? Good — create script file and execute with bash or zsh! Otherwise, you can use GPT for your day to day oneliner cli commands.
</details>


<details>
<summary>🙆 chezmoi, but no ansible</summary>

Started with shell scripts and [**stow**](https://www.gnu.org/software/stow/). It broke down on files that apps rewrite themselves (Claude Code, Hermes, Karabiner) and on a general layer plus a private per-machine layer merged into one file.

[**chezmoi**](https://www.chezmoi.io/) does that with built-ins: `modify_` templates own only the keys I care about, `run_onchange_` scripts replace the install script. Still one binary, still plain files.
</details>

<details>
<summary>🙂‍↔️ No Zellij, Tmux (but i might reconsider lmao)</summary>

While I am a fan of terminal multiplexers, they inherently introduce another layer of abstraction, additional keybinds and complexity to the terminal. It’s already pretty hard to grasp, why making it harder?

As an alternative, I propose using combination of [**Wezterm**](https://wezfurlong.org/wezterm/)'s Panes and [**AeroSpace**](https://github.com/nikitabobko/AeroSpace) window manager. **Wezterm** can manage panes, and **AeroSpace** will manage windows, as they were created for that.
</details>

<details>
<summary>🤔 Why AeroSpace?</summary>

Used [**yabai**](https://github.com/koekeishiya/yabai) for years, it's best in class, but it needs System Integrity Protection disabled for full functionality. [**AeroSpace**](https://github.com/nikitabobko/AeroSpace) doesn't, config is plain TOML, and the i3-style tree layout clicks fast if you've used a tiling WM before.

Still native MacOS windows, not virtual ones. Mission control shows all your workspaces at a glance, same as before.
</details>
<details>
<summary>💻 Use TUI, PLEASE</summary>

[**Lazygit**](https://github.com/jesseduffield/lazygit) is hands down my best productivity tool ever. It saved me tons of hours on my commits, branching, PRs, merging/rebasing.

Consider using TUI where you can. It’s like UI but faster. Tho I’d advise to be careful and not use the less popular/niche ones and stick to UI in those situations. For example [**DBeaver**](https://dbeaver.io/) over TUI SQL thingys. **DBeaver** is a best in industry DB UI, you can’t compete with it.

See the philosophy? Choose software wisely. Don’t pick something you’ll throw away soon. Pick stuff that will serve you for years with no maintenance. Get dat muscle memory, but be open for someting new! Maybe those SQL TUIs will get better!! Or AI will replace you (this is more probable)

Btw I don’t use Spotify TUI as I like seeing album covers. Music is an art and I want to experience it in its full, as it was designed by the artists.
</details>
