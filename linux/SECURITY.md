# Security

NetForge modifies **local** Linux network settings. No telemetry, no cloud, no router access.

## Permissions

- **root** required for install, sysctl, resolved, NetworkManager, systemd

## Defaults to review

| Setting | Impact |
|---------|--------|
| `DISABLE_FILE_SHARE=true` | Stops Samba and NFS (`smbd`, `nmbd`, `nfs-server`) |
| `DISABLE_SSHD=true` | Disables SSH server |
| `DISABLE_MDNS=false` | Leaves systemd-resolved multicast DNS on |

## Safe install

Clone and read `src/network-auto.sh` before running. Install only from [github.com/Pitchfork-and-Torch/netforge](https://github.com/Pitchfork-and-Torch/netforge). Prefer `./src/netforge-status.sh` (read-only) before elevating.

## Edge cases

| Situation | Guidance |
|-----------|----------|
| Captive portal (hotel/airport Wi-Fi) | Encrypted DNS (DoT) can block the portal page. Set `DNS_OVER_TLS=no` (not `false`) or run `clear-captive-portal.sh`, sign in, then `--restore`. |
| Corporate / always-on VPN | VPN metrics may override NetForge routing preference. Pause NetForge or raise Wi-Fi and Ethernet metrics in config if the VPN overrides routing. |
| Offline install | Bootstrap needs git clone once; later runs only touch local settings. |
| Multi-user machines | Install as root; logs under root or configured path - do not commit logs. |

## Uninstall

`sudo ./src/uninstall-network-auto.sh` removes the service and NetworkManager dispatcher. Add `--revert` to drop the sysctl and resolved drop-ins and restore DHCP DNS. VPN connections stay skipped when `RESPECT_VPN` is true.

## Captive portal recovery

If hotel/airport Wi-Fi will not show a login page after NetForge DNS changes, run **`./src/clear-captive-portal.sh`** (elevated), authenticate, then re-run the normal NetForge apply script.
