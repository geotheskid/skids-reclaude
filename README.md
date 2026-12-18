<p align="center">
  <img src="brand/icons/256x256.png" width="160" alt="#1 Skids ReClaude logo">
</p>

<h1 align="center">#1 Skids ReClaude</h1>

<p align="center"><b>Claude on Linux in about 220 MB instead of 1.4 GB.</b><br>
Claude Code in a light terminal window, as its own app, with a live usage bar.</p>

---

The Claude desktop app is a full browser engine (Electron): about **1.4 GB** of RAM and swap on a 4 GB laptop. Almost all of that draws the window; Claude itself is small. ReClaude opens the same Claude Code in a plain terminal window instead.

| | Claude desktop app | **ReClaude** |
|---|---|---|
| Memory | ~1,400 MB | **~220 MB** (measured: alacritty 97 MB + Claude Code 123 MB) |
| Launcher left running | — | **none**: the script starts the window and exits |
| 5-hour and weekly usage | in Settings | **always on screen, updated every minute** |
| MCP servers (Roblox Studio, etc.) | yes | yes, same settings |

Made for [#1 Skids ReStudios](https://github.com/geotheskid/skids-restudios): with ReClaude instead of the desktop app, Roblox Studio and Claude fit in 4 GB together.

## The usage bar

Under the prompt, refreshed every 60 seconds:

```
☾ 5-hour ▰▰▰▰▱▱▱▱▱▱ 42% used · 58% left · resets in 2h 14m · +0.40%/min · runs out in 1h 45m at this pace
☾ Weekly ▰▰▰▰▰▰▱▱▱▱ 61% used · 39% left · resets in 3d 4h · +0.05%/min
```

* **used / left** for your 5-hour and weekly limits, and when each resets
* **%/min**: how much you used in the last minute
* **runs out in…**: shown only when you'd hit the limit before it resets at the current pace
* green → yellow at 70% → red at 90%

It uses Claude Code's own status line, which reports your limits on Pro, Max and Ultra plans after Claude's first reply in a session. It applies only inside ReClaude; your other Claude settings aren't touched. Turn it off with `usage_bar = 0`.

## Install

```bash
git clone https://github.com/geotheskid/skids-reclaude
cd skids-reclaude
./install.sh
```

Then open **#1 Skids ReClaude** from your app menu and sign in once. Right-click it for **Continue last conversation** and **Settings**.

You need a terminal (**foot**, alacritty or kitty; ReClaude picks the lightest one installed), `jq` for the usage bar, and Claude Code: either the copy the Claude desktop app keeps updated (the app doesn't need to be open) or a standalone [Claude Code](https://claude.com/claude-code) install.

## Settings

`~/.config/skids-reclaude/config`:

```ini
folder = ~/RobloxProjects   # where Claude starts
terminal = auto             # auto | foot | alacritty | kitty
font_size = 11
usage_bar = 1
```

## What you give up

The desktop app's panes (task list, browser, artifacts, sessions sidebar). ReClaude is the text conversation, which is the part doing the work.

## License

MIT. Not affiliated with Anthropic. ReClaude starts the official Claude Code; it does not modify it.
