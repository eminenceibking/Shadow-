# ShaDow MD

**ShaDow MD** is an independent WhatsApp multi-session bot project maintained by **IBKing**. It is based on the Levanter MD codebase and retains its plugin-driven architecture, group-management tools, media utilities and optional messaging API.

## Core capabilities

- Multi-session WhatsApp connectivity.
- Built-in and external plugin support.
- Group moderation: anti-link, anti-spam, anti-word, warnings and greetings.
- Media tools for stickers, conversions and supported downloads.
- Optional HTTP API and webhooks.
- Multiple language packs.

## Requirements

- Node.js 20 or newer
- Yarn 1.22.22
- FFmpeg and the image/media dependencies required by the selected plugins

## Setup

1. Clone this repository:

   ```bash
   git clone https://github.com/eminenceibking/Shadow-.git shadow-md
   cd shadow-md
   ```

2. Install dependencies:

   ```bash
   yarn install
   ```

3. Create `config.env` from `config.env.example` and set your WhatsApp session ID:

   ```env
   SESSION_ID=your_session_id_here
   PREFIX=.
   SUDO=your_number
   STICKER_PACKNAME=❤️,IBKing
   VPS=true
   AUTO_UPDATE=false
   AJOIN=false
   ```

4. Start the bot:

   ```bash
   npm start
   ```

Keep `config.env`, session credentials and API keys private. Do not commit them to GitHub.

## Important configuration

| Variable | Purpose | Default |
|---|---|---|
| `SESSION_ID` | WhatsApp session credential | Required |
| `PREFIX` | Command prefix | `^[.,!]` |
| `SUDO` | Bot owner/admin number | Empty |
| `STICKER_PACKNAME` | Sticker pack attribution | `❤️,IBKing` |
| `AUTO_UPDATE` | Automatic update behaviour | `false` |
| `AJOIN` | Accept WhatsApp group join requests | `false` |
| `BOT_LANG` | Bot response language | `en` |
| `API_MODE` | Enable the optional API | `false` |

**Note:** `AJOIN` refers to accepting group join requests. It is not a channel-follow setting. Automatic updates are disabled by default; keep them disabled while using a customised fork.

## Optional API mode

The project includes an optional API mode for sending messages and receiving incoming-message webhooks.

Set these values in `config.env` when you intentionally enable it:

```env
API_MODE=true
API_KEY=replace_with_a_long_random_secret
PORT=3000
API_PUBLIC_URL=https://your-domain.example
API_WEBHOOK_URL=https://your-webhook.example/endpoint
```

Supported modes:

- `API_MODE=false` — bot only.
- `API_MODE=true` — bot and API.
- `API_MODE=only` — API only.

Protect the API key. It grants access to the bot's connected sessions.

## Docker

Build the image from this repository's own source:

```bash
docker build -t shadow-md .
```

The Dockerfile copies the checked-out repository into the image; it does not clone the upstream Levanter repository during the build.

## Project direction

ShaDow MD is being customised as an independent project. The original Levanter-derived features and required third-party credits are being retained while branding, deployment defaults and unwanted upstream-specific behaviour are reviewed.

## Credits and upstream

- **Levanter MD** — original codebase used as the foundation: [lyfe00011/levanter](https://github.com/lyfe00011/levanter).
- **Yusuf Usta** — creator of [WhatsAsena](https://github.com/yusufusta/WhatsAsena).
- **@adiwajshing** — Baileys project credit in the original upstream README: [Baileys](https://github.com/adiwajshing/Baileys).

ShaDow MD is an independent fork/customisation and is not presented as the official Levanter project.
