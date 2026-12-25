# transfuse

One command that deploys a Blood web app to Vercel as a container. See README.md for layout and use.

## Invariants

- Files transfuse writes start with `MARKER`; a file without it is never overwritten.
- Never deploy into an existing Vercel project by name, and create with `project add` then `link`: a bare `link` adopts same-named projects and connects the Git repo.
- A project's first deployment is Production even without `--prod`: a preview needs a READY Production deployment first.
- Vercel reads `.vercelignore` only, not `.gitignore`: keep secrets out through it.
- A port is never guessed: read it, or refuse and ask for `--app-port`.
- Blood's server allows 32 header fields, so the nginx template forwards a fixed list, never everything.
- Values from `package.blood` reach the Dockerfile only after `is_plain_name`.
- Released Blood has no `pkg/html`; HTML is built with `http.HtmlBuf`. The source checkout is ahead of releases.

## Check

    cd cli && blood check && blood test && blood lint
    cd site && blood check && blood test
