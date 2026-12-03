# eutychia-org-services

Self-hosted infrastructure definitions for `eutychia.org`, combining Docker Compose services behind Traefik on a home server with a WireGuard-linked Caddy reverse proxy on a VPS.

![Docker](https://img.shields.io/badge/Docker%20Compose-2496ED?style=flat-square&logo=docker&logoColor=white)
![Caddy](https://img.shields.io/badge/Caddy-1F88C0?style=flat-square&logo=caddy&logoColor=white)
[![License](https://img.shields.io/badge/license-AGPL--3.0-blue?style=flat-square)](https://github.com/jukefr/eutychia-org-services/blob/main/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## Architecture

- **Host machine (`host/`):** Runs the Docker Compose stacks behind Traefik (`host/_traefik/`) and terminates the WireGuard host side. Includes `host/crontab` for log cleanup and Nextcloud cron tasks.
- **Proxy VPS (`proxy/`):** Connects over WireGuard and terminates public traffic with a custom Caddy 2 build (`layer4` + `gandi` DNS plugin) configured in `proxy/Caddyfile.json`.

## Setup notes

### Host machine

Requires Docker and Docker Compose. Start `host/_traefik/` first, then bring up the individual service directories under `host/`.

### Proxy VPS

See `proxy/init.sh` for the initial VPS setup.

1. Download a custom Caddy build from [caddyserver.com/download](https://caddyserver.com/download) with the `layer4` and `gandi` modules included.
2. Export `GANDI_API_KEY` for DNS challenges (see [libdns/gandi](https://github.com/libdns/gandi)).
3. Point the `caddy.service` systemd unit at `proxy/Caddyfile.json` (Caddy loads JSON config automatically based on the `.json` extension without an `--adapter` flag).

## License

AGPL-3.0-or-later. See [LICENSE](./LICENSE).
