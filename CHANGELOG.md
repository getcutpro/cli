# Changelog

## 0.1.1 (2026-12-31)

- The CLI is now on npm as `@cutpro/cli`: run it with `npx @cutpro/cli help`, or install the `cutpro` command with `npm install -g @cutpro/cli` (Node.js 20.3 or newer).
- Breaking: releases no longer include `cutpro.tgz`, so installing from that download URL stops working. Use `npm install -g @cutpro/cli` instead.
- On systems without a standalone build, such as Alpine, the macOS and Linux installer now points you to the npm package.

## 0.1.0 (2026-12-31)

- First release of `cutpro`, the Cut.Pro command line: every API route is a command (over 200), with `help` for each, JSON answers, and distinct exit codes for API or network failures and for wrong usage.
- Sign in with `cutpro login`, which saves your API key in a file only you can read, or set `CUTPRO_API_KEY` for CI.
- `cutpro upload` sends videos of any size, uploading large files in parallel parts with automatic retries.
- `cutpro generate` creates images, videos or voices, waits for the result and can download it, with `--credits` to cap what you spend. `cutpro chat` prints a model's answer as it is written.
- Install with a checksum-verified script on macOS, Linux (not Alpine) or Windows, or through npm from the GitHub release with Node.js 20.3 or newer.
