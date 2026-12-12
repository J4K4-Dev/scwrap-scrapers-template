# scwrap-scrapers-template

[Scwrap](https://scwrap.dev) Scrapers for an instance that already runs. Every `.ts` file in `scrapers/` is one Scraper, a [one-file Scraper](https://scwrap.dev/deploy/one-file) with its Definition, Implementation and Release, and every push to `main` builds and deploys the changed ones on the instance. To set up a new instance as well, start from [scwrap-template](https://github.com/J4K4-Dev/scwrap-template) instead.

## Set up

1. Create a repository from this template and run `pnpm install`.
2. Ask the instance's admin to add you as a user; their link shows your first token. Make one for this repository's CI with `scwrap tokens create ci`. Every Scraper deploys under its plain name, such as `hn-top`, and every token of the instance can run and update it; the instance records which token deployed and ran it.
3. In the repository's settings, under **Secrets and variables → Actions**, add the variable `SCWRAP_INSTANCE_URL` (the instance's HTTPS origin, such as `https://scwrap.example.com`) and the secret `SCWRAP_INSTANCE_TOKEN`.
4. Replace `scrapers/hn-top.ts` with your first Scraper and push to `main`.

Until `SCWRAP_INSTANCE_URL` is set, CI only typechecks.

## Commands

The instance commands read `SCWRAP_INSTANCE_URL` and `SCWRAP_INSTANCE_TOKEN` from the environment, so they run the same on your machine and in CI.

| Command | Does |
| --- | --- |
| `pnpm typecheck` | Typecheck `scrapers/` locally. |
| `pnpm check` | Build every Scraper on the instance without deploying it. The instance typechecks with the full Effect diagnostics. |
| `pnpm run deploy` | Build and deploy every Scraper. The instance skips each one it already runs unchanged. |
| `pnpm scwrap deployments` | Show what the instance runs. |
| `pnpm scwrap remove <scraper-id>` | Remove a Scraper from the instance. |

## How CI deploys

[`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) runs `pnpm typecheck` and `pnpm check` on every pull request and push. On `main` it then runs [`scripts/deploy.sh`](scripts/deploy.sh), which calls `scwrap deploy <file>` for each Scraper and retries a deploy whose outcome is unknown. The workflow reads the token from a GitHub secret; to read it from a secrets manager such as Vault or OpenBao, replace the `env` blocks with that manager's action.

Deleting a file does not remove its Scraper from the instance, so a deploy never removes anything. Run `pnpm scwrap remove <scraper-id>` for that.

## Writing a Scraper

A Scraper file imports only `effect`, the `@scwrap` SDKs, `cheerio` and its own `.ts` files. Put helpers in a subdirectory such as `scrapers/lib/`, because every file directly in `scrapers/` is deployed. Keep `effect` at exactly `4.2.0` and every `@scwrap/*` package at the version the instance runs. [The scwrap CLI](https://scwrap.dev/deploy/cli) and [Your first Scraper](https://scwrap.dev/getting-started/your-first-scraper) cover the rest.
