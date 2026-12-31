# Cut.Pro CLI

[![npm](https://img.shields.io/npm/v/@cutpro/cli?style=flat-square&color=7C3AED&label=npm)](https://www.npmjs.com/package/@cutpro/cli)
[![release](https://img.shields.io/github/v/release/getcutpro/cli?style=flat-square&color=7C3AED)](https://github.com/getcutpro/cli/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-7C3AED?style=flat-square)](LICENSE)

[Cut.Pro](https://cut.pro) from the terminal: clip long videos, post to social networks, and generate videos, images and voices. Every route of the [API](https://cut.pro/docs/reference) is a command, and answers are JSON, ready for `jq`, a script or a coding agent.

```bash
cutpro upload podcast.mp4
cutpro create-submission <video-id>
cutpro list-clips <video-id> <submission-id> --sort rating --limit 5
cutpro generate "a dog surfing at sunset" --model bytedance/seedance-2.5 --seconds 5 --credits 300 --output dog.mp4
```

## Install

With Node.js 20.3 or newer, nothing to install:

```bash
npx @cutpro/cli help
```

To have the shorter `cutpro` used below, `npm install -g @cutpro/cli`, or get one file that needs no Node.js.

macOS and Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/getcutpro/cli/main/install.sh | sh
```

Windows, in PowerShell:

```powershell
irm https://raw.githubusercontent.com/getcutpro/cli/main/install.ps1 | iex
```

The download is checked against the checksum of the release. Run the same line again to update.

## Sign in

```bash
cutpro login
```

Paste a key from [cut.pro/studio/me/api-keys](https://cut.pro/studio/me/api-keys). It stays in `~/.config/cutpro/key`, readable only by you, until `cutpro logout`. In CI, set `CUTPRO_API_KEY` instead. A `.env` file in the folder is never read.

## Shortcuts

| Command                                | What it does                                                                                                                              |
| -------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `cutpro upload <file>`                 | Uploads a video of any size, in parallel parts. Reads its length and size with `ffprobe`, or takes `--duration`, `--width` and `--height` |
| `cutpro generate "<prompt>"`           | Gets the price, generates, waits and, with `--output`, downloads the file                                                                 |
| `cutpro chat "<message>" --model <id>` | Prints the answer as the model writes it. `-` reads the message from the standard input                                                   |

`generate --credits` is the most you accept to spend: above it, nothing is generated.

## Every route

`cutpro help` lists over 200 commands and `cutpro <command> --help` says what each one takes. Names follow the [reference](https://cut.pro/docs/reference): `listVideos` is `cutpro list-videos`.

```bash
cutpro list-posts --limit 5
cutpro delete-renders --render-ids 1 --render-ids 2
cutpro create-submission <video-id> --timeframe '{"start":0,"end":1800}'
cutpro create-post --data @post.json
cutpro create-webhook --url https://example.com/webhooks/cutpro --events post.published --events post.failed
```

- Repeat an option to send a list, and use `--no-<option>` to send `false`.
- A JSON field goes as text. The whole request can come in `--data '{...}'`, `--data @file.json` or `--data -`.
- `--workspace <id>` picks the workspace, for a key that reaches more than one.

## In scripts

```bash
cutpro list-clips "$video" "$submission" --sort rating | jq -r '.clips[].id'
```

Answers go to the standard output. An error prints `{"code":"VIDEO_NOT_FOUND","status":404}` to the standard error, and every code is in the [error catalog](https://cut.pro/docs/en/errors).

| Exit code | Meaning                                       |
| --------- | --------------------------------------------- |
| `0`       | It worked                                     |
| `1`       | The API or the network refused                |
| `2`       | Wrong command or option, and nothing was sent |

## Development

```bash
bun install
bun test
bun run compile --outfile cutpro
```

It is built on [`@cutpro/sdk`](https://github.com/getcutpro/sdk-js). `src/commands.ts` is generated from the public API contract, so a missing route is fixed in the API: see [contributing](https://github.com/getcutpro/.github/blob/main/CONTRIBUTING.md).

## License

MIT
