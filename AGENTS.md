# Agent instructions

This repository holds Scwrap Scrapers for an existing instance. Scwrap's docs are at https://scwrap.dev; an instance's `get_authoring_guide` MCP tool explains what it builds.

- Each file directly in `scrapers/` is one Scraper: Definition, Implementation and its Release as the default export. Helpers go in a subdirectory such as `scrapers/lib/`.
- Name a Scraper for what it scrapes, without a personal prefix: the instance puts it under its owner's prefix, so `hn-top` deployed with Christof's token becomes `christof/hn-top`. Never change an existing ID: callers use it.
- Deploy by committing to `main`; CI checks and deploys. Do not deploy with MCP deploy tools or a hand-run `pnpm run deploy`, so the repository always matches what the instance runs.
- To change a Scraper that is not in this repository yet, copy its installed source first (`pnpm scwrap source <id> --out <dir>` or MCP `get_scraper_source`), commit it unchanged, then make the change in a second commit.
- Run `pnpm typecheck` and, with instance credentials, `pnpm check` before pushing.
- Deleting a file does not remove its Scraper. Remove one only when asked, with `pnpm scwrap remove <id>`.
- Never commit or print a token.
