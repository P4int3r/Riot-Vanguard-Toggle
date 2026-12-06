# Riot Vanguard Toggle

A lightweight Windows batch script to cleanly disable and re-enable **Riot Vanguard** (`vgc` service, `vgk` kernel driver, and `vgtray` startup) without uninstalling it.

![Riot Vanguard Toggle Preview](preview.png)

---

## Features

> [!TIP]
> **Simple, safe, and reversible**
> - **Live Status Detection**: Displays the current startup and runtime status of `vgc`, `vgk`, and `vgtray.exe`, along with a `[Current]` badge on the active state.
> - **Full Startup Detection**: Automatically finds and toggles Vanguard Tray across all Windows startup locations (`HKLM`/`HKCU` Run keys & Startup folders).
> - **Clean Toggle**: Disables or restores all three Vanguard components in one step, with guards if Vanguard is already in the selected state or not installed.

---

## What Gets Disabled (and Restored)

| Component | Name | Type | When Disabled | When Enabled (Default) |
| :--- | :--- | :--- | :--- | :--- |
| **Vanguard User-Mode Service** | `vgc` | Windows Service | Stopped via `net stop` & startup set to `disabled` | Startup restored to `demand` (Manual) |
| **Vanguard Kernel Driver** | `vgk` | Kernel-Mode Driver | Stopped via `net stop` & startup set to `disabled` | Startup restored to `system` (Boot Driver) |
| **Vanguard Tray App** | `vgtray.exe` (`Riot Vanguard`) | Startup App | Process terminated (`taskkill`) & startup disabled across all Windows startup locations (`HKLM`/`HKCU` Run & Startup Folders) | Startup re-enabled across all detected startup locations |

> [!NOTE]
> Nothing is uninstalled or deleted. Your Riot Vanguard installation and configuration files remain untouched.

---

## How the Script Works

> [!IMPORTANT]
> 1. **Checks Current Status**: Detects whether `vgc`, `vgk`, and the Vanguard tray app are currently enabled/disabled and running/stopped.
> 2. **Disable (`[1]`)**: Closes `vgtray.exe`, disables its Windows startup entry, stops `vgc` and `vgk` if running, and sets both to `disabled`.
> 3. **Enable (`[2]`)**: Re-enables the tray startup entry and restores `vgc` (`demand`) and `vgk` (`system`) back to their defaults.
> 4. **Restart Prompt**: Asks if you want to reboot so the kernel driver (`vgk`) changes take full effect.

---

## Usage

1. Download **`Vanguard-Toggle.bat`** from the [Latest Release](https://github.com/P4int3r/Riot-Vanguard-Toggle/releases/latest).
2. Right-click **`Vanguard-Toggle.bat`** and select **Run as administrator**.
3. Choose an option:
   - `[1]` **Disable** Riot Vanguard (`vgc`, `vgk`, and tray startup)
   - `[2]` **Enable** Riot Vanguard (`vgc`, `vgk`, and tray startup)
   - `[3]` **Refresh** Service & Driver Status
   - `[0]` **Exit**
4. When prompted to restart, press `Y` for an instant reboot or `N` to return to the menu.

> [!NOTE]
> **Disabling after playing VALORANT / Riot-related games:**
> - Make sure **Riot Client** is completely closed from the system tray before running **`[1] Disable`**.
> - If `vgc` cannot be stopped right after a game session, **restart your PC** (press `Y` at the reboot prompt) — Vanguard locks `vgc` in memory while active after a game, and rebooting completes the disable cleanly.
> - Before playing Riot-related games again, run **`[2] Enable`** and **restart your PC** so `vgk` loads at boot.

---

## Can This Get You Banned?

> [!TIP]
> **No.** This script will **not** get you banned.

- **No tampering or bypassing**: The script never modifies game files, patches Vanguard binaries, injects code, or attempts to run Riot-related games without Vanguard active.
- **Standard Windows commands only**: It strictly uses built-in Windows administration utilities (`sc`, `net stop`, `taskkill`, and `reg`) to toggle service startup states and the Task Manager startup entry — the exact same actions you can perform manually in `services.msc` and Task Manager.
- **How Riot Games handles disabled Vanguard**: If you try to launch Riot-related games while Vanguard is disabled, the game simply shows a notification telling you that Vanguard is not running and that a reboot is required. Once you run **`[2] Enable`** and restart your PC, Vanguard loads normally at boot and you can play as usual.

> [!CAUTION]
> Use this script only to disable Vanguard when you are *not* playing Riot-related games, and always re-enable Riot Vanguard and restart your PC before launching any Vanguard-protected game.

---

## Requirements

> [!WARNING]
> - Windows 10 / Windows 11
> - Administrator privileges
> - Riot Vanguard installed
