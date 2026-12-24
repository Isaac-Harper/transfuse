# transfuse

Deploys a Blood web app to Vercel with one command.

    cd your-blood-app
    transfuse            # preview
    transfuse --prod     # Production (a new project's first deploy must be this)
    transfuse --init     # write the deploy files only

Needs `blood` and a logged-in `vercel` CLI.

## Layout

- `cli/`: the command, written in Blood
- `site/`: the landing page and installer download, a Blood server deployed with `transfuse`
- `scripts/release.sh`: rebuild the binary the site serves

## Ship a change

    scripts/release.sh
    cd site && transfuse --prod

## Limits

- The installer serves an Apple silicon Mac binary only.
- The proxy forwards a fixed list of request headers; custom headers do not reach the app.
- No WebSocket upgrade.
