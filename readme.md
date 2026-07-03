# Claude Theme for Warp

A [Warp Terminal](https://www.warp.dev/) theme based on the **Claude Design System**.

## Themes

* **Claude Dark** (`claude-dark.yaml`)
* **Claude Light** (`claude-light.yaml`)

## Installation

### Automatic (Windows)

Run the PowerShell installer:

```powershell
.\install.ps1
```

This copies the theme files to your Warp themes directory:

```text
%APPDATA%\warp\Warp\data\themes
```

Restart Warp (or wait a few seconds for it to pick up the new files), then select **Claude Dark** or **Claude Light** from:

**Settings → Appearance → Themes**

### Manual Installation

Copy the theme files into the Warp themes directory:

```text
%APPDATA%\warp\Warp\data\themes
```

Example:

```powershell
Copy-Item .\claude-dark.yaml "$env:APPDATA\warp\Warp\data\themes" -Force
Copy-Item .\claude-light.yaml "$env:APPDATA\warp\Warp\data\themes" -Force
```

> **Note:** Warp stores themes under `%APPDATA%` (Roaming), not `%LOCALAPPDATA%` (Local). Themes and tab configs are "portable" user data and live in Roaming, while settings, logs, and the local database are machine-specific and live in Local.

## Screenshots

> Screenshots coming soon.

## Related Projects

* VS Code Theme: https://github.com/agilarasu/vscode-claude-theme