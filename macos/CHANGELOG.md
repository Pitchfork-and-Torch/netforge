# Changelog

## 2.1.3 - 2026-12-10

- Service ordering no longer stops the apply when there is no third network service. That path aborted on bash 3.2 when the extra list was empty.
- The installer refuses to run when `INSTALL_DIR` is the source tree.
- Security notes no longer mention firewall or `pmset` changes the scripts do not make. Uninstall notes mention `--revert`.
- Config files saved with Windows line endings still load.

## 2.1.2 - 2026-10-01

- `netforge-status.sh --sample` names the captive plan (skip VPN, captive DNS, then restore) and does not say fail closed.

## 2.1.1 - 2026-09-18

- Captive-portal recovery skips VPN services when `RESPECT_VPN=true`
- Captive recovery clears DNS to DHCP on non-VPN services (portal can inject its resolver)
- `DISABLE_AWDL=false` (default) keeps AWDL up; wired Ethernet no longer forces `awdl0` down
- Status as a non-root user reads `/var/log/netforge` last-run/log when present
- `uninstall-network-auto.sh --revert` restores DHCP DNS on non-VPN services

## 2.0.0 - 2026-07-24

- Captive portal probe / clear DNS / `--restore`
- Status `--json` / `--html` / last-run
- `RESPECT_VPN`, `--dry-run`
- Config profiles
- Landing: https://github.com/Pitchfork-and-Torch/netforge

## 1.0.3

Prior stable.
