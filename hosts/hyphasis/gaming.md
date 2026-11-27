# Local Steam gaming on Hyphasis

Hyphasis uses the official NixOS Steam module on the existing KDE Plasma desktop. The module enables 32-bit Mesa graphics and PipeWire ALSA support, along with Steam's device-access rules for supported controllers. Both AMD GPUs were detected with Mesa RADV, and the monitor was connected to the RX 9070 XT. Steam is unfree and uses the host's existing unfree policy.

Steam Remote Play, dedicated-server, and LAN game-transfer firewall exceptions are off. Sunshine and Moonlight are not configured. Steam still needs outbound Internet access for login and downloads. No custom Proton build or additional gaming utilities are required for the initial test.

## First launch after operator activation

1. Open **Steam** from Plasma or run `steam` as your regular user. Let Steam update its client and sign in. In **Settings → Remote Play**, leave Remote Play disabled for a local-only setup.
2. Install and launch a Linux-native game you own. Check display, audio, and input. If using a controller, check that Steam detects it in **Settings → Controller**.
3. Try a Windows title with Valve Proton. If Steam doesn't select Proton automatically, open the game's **Properties → Compatibility** and select an official Proton version. Allow the runtime and shaders to download. Per-game anti-cheat and other compatibility constraints still apply.
4. Start with the Balanced power profile. Try [per-game Performance mode](power.md) only if measurements show a benefit.

A successful NixOS build validates the packaged configuration, not Steam sign-in, controller behavior, or a game's runtime compatibility. If Steam fails to start, run `steam` from a Plasma terminal and keep the error output for troubleshooting.
