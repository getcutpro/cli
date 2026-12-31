# Changelog

## 0.1.0 (2026-12-31)

- First release of `cutpro`, the Cut.Pro command line: every API route is a command (over 200), with `help` for each, JSON answers, and distinct exit codes for API or network failures and for wrong usage.
- Sign in with `cutpro login`, which saves your API key in a file only you can read, or set `CUTPRO_API_KEY` for CI.
- `cutpro upload` sends videos of any size, uploading large files in parallel parts with automatic retries.
- `cutpro generate` creates images, videos or voices, waits for the result and can download it, with `--credits` to cap what you spend. `cutpro chat` prints a model's answer as it is written.
- Install with a checksum-verified script on macOS, Linux (not Alpine) or Windows, or through npm from the GitHub release with Node.js 20.3 or newer.
