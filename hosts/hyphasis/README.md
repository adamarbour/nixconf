# Hyphasis hardware

See [gaming power management](power.md) for the desktop power policy and per-game Performance mode.

Redistributable firmware is enabled in [`default.nix`](default.nix). The generated [`hardware-configuration.nix`](hardware-configuration.nix) uses that setting as the default for AMD CPU microcode updates.

ASRock B650E PG-ITX WiFi with a Ryzen 7 7800X3D. The running system was inspected without changing device settings:

| Device | Observed support |
| --- | --- |
| Ryzen integrated GPU and Radeon RX 9070 XT | Both bound to `amdgpu` and were reported by Vulkan with Mesa RADV. The connected DisplayPort monitor was on the discrete GPU. |
| Intel Wi‑Fi and Realtek Ethernet | `iwlwifi` and `r8169` were bound. Wi‑Fi was up; Ethernet had no active link during inspection. |
| Samsung 990 EVO Plus NVMe | Bound to `nvme`; the running system was using the existing encrypted root. |
| Onboard and GPU audio, Scarlett Solo 4th Gen | Present in PipeWire; the Scarlett was the default input and output. |
| Elgato Facecam MK.2 | Bound to `uvcvideo` and visible to PipeWire. It enumerated at 480 Mb/s through the current hub chain. For USB 3 modes, try a direct SuperSpeed port and cable, then recheck with `lsusb -t`. |
| Keychron K2 HE, Razer mouse, and LED controller | All bound to `usbhid`; vendor-specific controls were not tested. |
| YubiKey and Stream Deck Plus | Both enumerated and their relevant HID nodes had active-session ACLs. See [YubiKey setup](yubikey.md) for sudo enrollment and SSH. No smart-card service or Stream Deck app was added. |

No Bluetooth controller appeared in USB or `rfkill`, though the kernel has `btusb`. Check whether the controller is enabled and visible after a full shutdown before enabling a Bluetooth service. Device detection does not verify every peripheral feature: vendor-specific configuration, RGB control, smart-card workflows, and Ethernet connectivity were not exercised.

Use `nix develop` for diagnostics such as `lspci -nnk`, `lsusb -t`, `ethtool -i enp9s0`, `iw dev`, `aplay -l`, `v4l2-ctl --list-devices`, `sensors`, `glxinfo -B`, `vulkaninfo --summary`, and `vainfo`. Run graphics probes from the desktop session where possible. Do not use probing or configuration subcommands that change device state during inventory.
