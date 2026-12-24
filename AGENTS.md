# transfuse

One command that deploys a Blood web app to Vercel as a container. See README.md for layout and use.

## Invariants

- Files transfuse writes start with `MARKER`; a file without it is never overwritten.
- Blood's server allows 32 header fields, so the nginx template forwards a fixed list, never everything.
- Values from `package.blood` reach the Dockerfile only after `is_plain_name`.
- Released Blood has no `pkg/html`; HTML is built with `http.HtmlBuf`. The source checkout is ahead of releases.
- No AI or assistant credits in anything that ships.

## Check

    cd cli && blood check && blood test && blood lint
    cd site && blood check && blood test
