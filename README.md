# transfuse

Deploys a Blood web app to Vercel with one command.

    npm i -g transfuse-cli

    cd your-blood-app
    transfuse            # preview, once a --prod deploy exists
    transfuse --prod     # Production (a new project's first deploy must be this)
    transfuse --init     # write the deploy files only

Needs `blood` and a logged-in `vercel` CLI.

## Layout

- `cli/`: the command, written in Blood
- `site/`: the landing page and installer download, a Blood server deployed with `transfuse`
- `scripts/release.sh`: build the macOS binary and fetch the Linux ones CI built
- `npm/`: the `transfuse-cli` package; copy the binaries from `site/dist/` to `npm/bin/` before `npm publish`

## Ship a change

    scripts/release.sh
    cd site && transfuse --prod

## Limits

- Runs on Apple silicon Macs and Linux (x86_64 or arm64, glibc 2.34 or newer).
- The proxy forwards a fixed list of request headers; custom headers do not reach the app.
- No WebSocket upgrade.
- No path dependencies or workspaces: only the app folder is uploaded.
- Files Git ignores are not uploaded. To ship an ignored folder, edit `.vercelignore`, remove its first line and add `!/folder/`.
- Needs Vercel CLI 55 or newer.
- The port must be a literal in a `serve` or `listen` call, or the app must read `PORT`, else pass `--app-port`.

## License

MIT. The fonts in `site/assets/` are under the SIL Open Font License, included beside them.
