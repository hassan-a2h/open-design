# Local Development — Start the Server

The only supported local lifecycle entry point is `pnpm tools-dev`. Do not use root `pnpm dev`, `pnpm start`, or manual daemon/web spawning — those bypass the unified port, namespace, and log path management.

## Prerequisites

- Node `~24` (Corepack-enabled)
- `pnpm@10.33.2` (Corepack selects the version pinned in `package.json`)

## Install

```bash
pnpm install
```

Run this after any package manifest, workspace, or command-entry change.

## Start

```bash
pnpm tools-dev start web
```

This starts the daemon **and** the web UI in the background, assigns free ports, and prints the URLs:

```
daemon: started · running · http://127.0.0.1:<port>
web:    started · running · http://127.0.0.1:<port>
```

Open the **web URL** in your browser.

## Check status

```bash
pnpm tools-dev status --json
```

## View logs

```bash
pnpm tools-dev logs web
pnpm tools-dev logs daemon --json
```

Logs are written under `.tmp/tools-dev/<namespace>/logs/`.

## Stop

```bash
pnpm tools-dev stop
```

## Custom ports

```bash
pnpm tools-dev run web --daemon-port 7456 --web-port 3000
```

Use `run` instead of `start` when you want the command to stay foregrounded (e.g. in a single terminal).

## First-run setup (one-time)

1. Open the web URL
2. **Settings** → paste your API key and hit **Test Connection**
3. The default mode is `api` (proxy to upstream provider). If you want a local CLI agent instead, switch to `daemon` mode and pick an installed agent.

## Common commands

| Task | Command |
|---|---|
| Start everything | `pnpm tools-dev start` |
| Start web only | `pnpm tools-dev start web` |
| Restart after code change | `pnpm tools-dev restart web` |
| Quick health check | `pnpm tools-dev check` |
| Validate before PR | `pnpm guard && pnpm typecheck` |
