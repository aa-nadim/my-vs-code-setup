# My VS Code Setup

My personal Visual Studio Code settings for JavaScript and React work: Prettier formatting on save, Git Bash as the terminal, word wrap, and no minimap.

▶️ Video walkthrough (1 minute): https://youtu.be/JeZSzg2-YCU

## What's inside

| File | What it is |
|---|---|
| [`settings.json`](settings.json) | My VS Code user settings, grouped and commented |
| [`extensions.txt`](extensions.txt) | Extensions the settings need |
| [`scripts/install.ps1`](scripts/install.ps1) | One-command install for Windows |
| [`scripts/install.sh`](scripts/install.sh) | One-command install for macOS and Linux |

## Install

### Option 1: copy and paste (1 minute)

1. In VS Code press `Ctrl+Shift+P` (`Cmd+Shift+P` on Mac) and run **Preferences: Open User Settings (JSON)**.
2. Select everything in the file and delete it.
3. Copy everything from [`settings.json`](settings.json) and paste it in.
4. Save. Then install the extensions listed below.

### Option 2: script

The script backs up your current `settings.json`, copies mine in, and installs the extensions.

```powershell
git clone https://github.com/aa-nadim/my-vs-code-setup.git
cd my-vs-code-setup
powershell -ExecutionPolicy Bypass -File scripts\install.ps1
```

```bash
git clone https://github.com/aa-nadim/my-vs-code-setup.git
cd my-vs-code-setup
bash scripts/install.sh
```

## Extensions

| Extension | ID | Why |
|---|---|---|
| Prettier - Code formatter | `esbenp.prettier-vscode` | Formats code on save and on paste |
| One Dark Pro | `zhuangtongfa.material-theme` | Theme (optional; turn it on in `settings.json`) |

Install from the terminal:

```bash
code --install-extension esbenp.prettier-vscode
code --install-extension zhuangtongfa.material-theme
```

> If Prettier is not installed, format on save does nothing and VS Code shows *"Extension 'Prettier - Code formatter' is configured as formatter but it cannot format..."*.

## What each setting does

### Editor
| Setting | Value | Effect |
|---|---|---|
| `editor.fontSize` | `14` | Font size in the editor |
| `editor.tabSize` | `2` | 2 spaces per indent |
| `editor.wordWrap` | `"on"` | Long lines wrap; no side scrolling |
| `editor.minimap.enabled` | `false` | Hides the code minimap on the right |
| `editor.cursorBlinking` | `"expand"` | Smooth expanding cursor |

### Formatting (Prettier)
| Setting | Value | Effect |
|---|---|---|
| `editor.defaultFormatter` | `esbenp.prettier-vscode` | Prettier formats every file |
| `editor.formatOnSave` | `true` | Format when you save |
| `editor.formatOnPaste` | `true` | Format pasted code |
| `prettier.semi` | `true` | Add semicolons |
| `prettier.singleQuote` | `true` | `'single'` quotes in JS |
| `prettier.jsxSingleQuote` | `true` | Single quotes in JSX too |

### Files, JavaScript and React
| Setting | Value | Effect |
|---|---|---|
| `files.autoSave` | `"off"` | Save by hand with `Ctrl+S` (so format on save runs) |
| `javascript.updateImportsOnFileMove.enabled` | `"always"` | Fix imports automatically when you move or rename a file |
| `emmet.includeLanguages` | `javascript → javascriptreact` | Emmet HTML shortcuts work inside `.js` React files |

### Terminal and window
| Setting | Value | Effect |
|---|---|---|
| `terminal.integrated.defaultProfile.windows` | `"Git Bash"` | New terminals open Git Bash on Windows (needs [Git for Windows](https://git-scm.com/download/win)) |
| `terminal.integrated.fontSize` | `14` | Terminal font size |
| `window.zoomLevel` | `2` | Zooms the whole VS Code window in |

## Make it yours

- Too big? Lower `window.zoomLevel` to `0` or `1`.
- Want the theme? Remove the `//` in front of `"workbench.colorTheme"`.
- Prefer double quotes? Set `prettier.singleQuote` and `prettier.jsxSingleQuote` to `false`.

## Undo

The install script saves your old file next to the new one as `settings.json.backup-<date>`. Copy it back over `settings.json` to undo.

Settings file location:
- Windows: `%APPDATA%\Code\User\settings.json`
- macOS: `~/Library/Application Support/Code/User/settings.json`
- Linux: `~/.config/Code/User/settings.json`

---

Made by [Abdul Awal Nadim](https://github.com/aa-nadim) · More videos on [YouTube @aa_nadim](https://www.youtube.com/@aa_nadim)
