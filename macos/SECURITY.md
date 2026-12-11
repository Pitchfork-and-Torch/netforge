# Security

NetForge modifies **local** macOS network settings. No telemetry, no cloud, no router access.

## Permissions

- **root** (`sudo`) for install and `networksetup` / `sysctl` / LaunchDaemon changes

## macOS-specific notes

- DNS is applied via `networksetup` (not DoH by default)
- Disabling File Sharing / Remote Login affects system services you may rely on
- LaunchDaemon runs skip `systemsetup` for sharing changes (it can hang without a TTY); `launchctl` is used instead
- `DISABLE_AWDL` is best-effort - Apple removed or restricted AWDL disable APIs on recent macOS releases

## Safe install

Clone and read `src/network-auto.sh` before running. Install only from [github.com/Pitchfork-and-Torch/netforge](https://github.com/Pitchfork-and-Torch/netforge). Prefer `./src/netforge-status.sh` (read-only) before elevating.

## Edge cases

| Situation | Guidance |
|-----------|----------|
| Captive portal | Custom DNS can slow portal detection. Run `clear-captive-portal.sh` (it clears non-VPN DNS back to DHCP), sign in, then `--restore`. |
| VPN / always-on | Service order (Ethernet before Wi-Fi) may interact with VPN virtual interfaces - review with status script. |
| Offline | After first clone, applies only local settings; no network required to re-run. |
| MDM / supervised Macs | Org profiles can override `networksetup` - NetForge cannot fight MDM. |

## Uninstall

`sudo ./src/uninstall-network-auto.sh` removes the LaunchDaemon. Add `--revert` to restore DHCP DNS on non-VPN services.

## Captive portal recovery

If hotel/airport Wi-Fi will not show a login page after NetForge DNS changes, run **`./src/clear-captive-portal.sh`** (elevated), authenticate, then re-run the normal NetForge apply script.
