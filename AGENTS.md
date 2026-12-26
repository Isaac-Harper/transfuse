# transfuse

One command that deploys a Blood web app to Vercel as a container. See README.md for layout and use.

## Invariants

- Files transfuse writes start with `MARKER`; a file without it is never overwritten.
- Never deploy into an existing Vercel project by name, and create with `project add` then `link`: a bare `link` adopts same-named projects and connects the Git repo.
- A project's first deployment is Production even without `--prod`: a preview needs a READY Production deployment first.
- Vercel reads `.vercelignore` only, not `.gitignore`: keep secrets out through it.
- A port is never guessed: read it, or refuse and ask for `--app-port`.
- Blood's server allows 32 header fields, by default (apps can raise it since 0.0.23), so the nginx template forwards a fixed list, never everything.
- Values from `package.blood` reach the Dockerfile only after `is_plain_name`.
- HTML is built with `html.Buffer` from `pkg/html` (Blood 0.0.23). The source checkout can be ahead of releases.

## Check

    cd cli && blood check && blood test && blood lint
    cd site && blood check && blood test
