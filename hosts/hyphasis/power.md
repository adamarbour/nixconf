# Gaming power management on Hyphasis

Keep **Balanced** for normal desktop use. On the Ryzen 7 7800X3D, AMD P-State is already in active EPP mode, with CPU boost enabled. The `powersave` governor name in this mode does **not** mean the CPU is locked to low clocks: Balanced currently requests `balance_performance`, and the CPU can still boost. Both AMD GPUs report automatic DPM. The desktop exposes a working CPU Performance profile; no ACPI platform profile was detected.

Hyphasis explicitly uses `power-profiles-daemon`, which Plasma already enabled. Do not layer TLP, tuned, auto-cpufreq, or GameMode CPU/governor tuning on top of it. GameMode is installed for compatibility, but no user is granted its privileged tuning group and the renice capability is disabled. Leave GPU clock selection, PCIe runtime power settings, and CPU voltage at their defaults unless measurements identify a specific problem. This policy does not change firmware settings or KDE suspend and screen-lock behavior.

## Try Performance for one game

From the local desktop session, if the game is launched directly:

```sh
powerprofilesctl launch --profile performance -- /path/to/game
```

For Steam, if installed, use this as a per-game launch option:

```text
powerprofilesctl launch --profile performance -- %command%
```

The hold lasts while the wrapped command is running. If a launcher exits before its game, switch profiles in Plasma instead and return to Balanced afterward. Use `powerprofilesctl get` and `powerprofilesctl list-holds` to check the active profile and hold during gameplay; check again after exit. No persistent switch is needed for a game that stays in the wrapped foreground process.

Start with Balanced, then compare the same repeatable scene or benchmark in Performance at identical game settings. Check frame-time consistency and temperatures, not just average FPS. Keep a per-game override only if it helps. No gaming benchmark or wall-power measurement was performed as part of this change.
