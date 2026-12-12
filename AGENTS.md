# Agent instructions

This repository holds Scwrap Scrapers for an existing instance. Scwrap's docs are at https://scwrap.dev; an instance's `get_authoring_guide` MCP tool explains what it builds.

- Each file directly in `scrapers/` is one Scraper: Definition, Implementation and its Release as the default export. Helpers go in a subdirectory such as `scrapers/lib/`.
- A Scraper's ID is its plain name, such as `hn-top`, in one list the whole instance shares: every token can run and update every Scraper. Name a Scraper for what it scrapes, check with `pnpm scwrap deployments` that the name is free, and never rename an existing one: callers use its ID.
- Deploy by committing to `main`; CI checks and deploys. Do not deploy with MCP deploy tools or a hand-run `pnpm run deploy`, so the repository always matches what the instance runs.
- To change a Scraper that is not in this repository yet, copy its installed source first (`pnpm scwrap source <id> --out <dir>` or MCP `get_scraper_source`), commit it unchanged, then make the change in a second commit.
- Run `pnpm typecheck` and, with instance credentials, `pnpm check` before pushing.
- Deleting a file does not remove its Scraper. Remove one only when asked, with `pnpm scwrap remove <id>`.
- Never commit or print a token.
