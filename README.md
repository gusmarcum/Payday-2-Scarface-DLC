# Payday 2 Scarface DLC Unlocker

![Scarface in Payday 2](screenshots/scarface_suit.webp)

The Scarface Character Pack and Scarface Heist DLCs were pulled from Steam, so you can't buy them anymore. The two unlockers that already exist on GitHub are both broken. One crashes on Steam because it tries to access the Epic Games DLC manager, and the other only hooks the base class, which Steam's DLC check doesn't always go through. This one actually works.

It unlocks both Scarface DLCs without touching anything you already own on Steam.

## What it unlocks

**Scarface Character Pack** (internal name: `chico`)
- Scarface playable character
- Scarface and Scarface Begins masks
- Little Friend 7.62, Lumber Lite L2, Injector
- Kingpin perk deck

| Character Select | Little Friend 7.62 | Kingpin Perk Deck | Injector |
|---|---|---|---|
| ![Character Select](screenshots/character_select.webp) | ![Little Friend](screenshots/little_friend.webp) | ![Kingpin](screenshots/kingpin.webp) | ![Injector](screenshots/injector.webp) |

**Scarface Heist** (internal name: `friend`)
- The Scarface Mansion heist
- Commando 101, Hotline 8000X
- Exalted, Golden Hour, Barrori Flex, Panthera Tigris masks
- Red Velvet, Oxidized Copper, Black Marble, Golden Hour materials
- Liberty Flame, Coin, Diablada, Cracks patterns

## How it works

The script hooks `_check_dlc_data` and `_verify_dlcs` on all three platform DLC managers (`WINDLCManager`, `WinSteamDLCManager`, `WinEpicDLCManager`) with safe nil checks so it won't crash regardless of which platform you're on. It also directly sets the verified flag as a fallback. Your paid DLC is unaffected because the hooks call the original check for everything that isn't Scarface.

## Install

1. Install [SuperBLT](https://superblt.znix.xyz) if you don't have it already.
2. Download this repo (Code > Download ZIP, or clone it).
3. Copy the `Scarface-DLC` folder into your Payday 2 mods directory.
   That's usually `C:\Program Files (x86)\Steam\steamapps\common\PAYDAY 2\mods\`.
4. Launch Payday 2. Scarface will be available in character select.

## Cheater tag

You will NOT get a cheater tag for using the Scarface character, the Kingpin perk deck, or the Injector equipment. You WILL get a cheater tag if you're not hosting and you use any of the Scarface weapons, masks, materials, or patterns.

## Why the other versions don't work

**jetkai/Payday-2-Scarface-DLC**: Only overrides `WINDLCManager._verify_dlcs`. On Steam, the game uses `WinSteamDLCManager`, which can bypass that override entirely.

**tsk.xz/scarface**: Hooks `_check_dlc_data` on `WinSteamDLCManager`, `WinEpicDLCManager`, and `WINDLCManager`, which is the right idea. The problem is it accesses `WinEpicDLCManager._check_dlc_data` without checking if `WinEpicDLCManager` exists first. On Steam, that class is nil, so the script crashes with a fatal error on line 24 and takes the whole DLC hook chain down with it. It also only unlocks `chico` (the character pack) and not `friend` (the heist).

## Requirements

- Payday 2 (Steam or Epic)
- [SuperBLT](https://superblt.znix.xyz)

Tested and confirmed working on Steam. If you're on Epic, let me know if it works by opening an issue.
