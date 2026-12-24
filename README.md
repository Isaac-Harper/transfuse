# transfuse

Deploys a Blood web app to Vercel with one command.

    npm i -g transfuse-cli

    cd your-blood-app
    transfuse            # preview
    transfuse --prod     # Production (a new project's first deploy must be this)
    transfuse --init     # write the deploy files only

Needs `blood` and a logged-in `vercel` CLI.

## Layout

- `cli/`: the command, written in Blood
- `site/`: the landing page and installer download, a Blood server deployed with `transfuse`
- `scripts/release.sh`: rebuild the binary the site serves
- `npm/`: the `transfuse-cli` package; its binary is the live download, copied in before `npm publish`

## Ship a change

    scripts/release.sh
    cd site && transfuse --prod

## Limits

- The installer serves an Apple silicon Mac binary only.
- The proxy forwards a fixed list of request headers; custom headers do not reach the app.
- No WebSocket upgrade.
- No path dependencies or workspaces: only the app folder is uploaded.
- Files Git ignores are not uploaded. To ship an ignored folder, edit `.vercelignore`, remove its first line and add `!/folder/`.
- Needs Vercel CLI 55 or newer.
- The port must be a literal in a `serve` or `listen` call, or the app must read `PORT`, else pass `--app-port`.

## License

MIT. The fonts in `site/assets/` are under the SIL Open Font License, included beside them.
