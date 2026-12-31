---
name: hermes
description: Send a one-shot message to the Hermes agent on bee (the Telegram-connected instance) with hermes-bee. Use when the user asks to message, ask, or hand a task to Hermes.
---

# Hermes

```bash
hermes-bee "message text"
printf '%s' "message text" | hermes-bee
```

The wrapper prints only the reply. Each call starts a new session, so make the message self-contained. It uses `http://bee:8642` by default and reads the key from `~/.config/hermes-bee/key`. Override with `HERMES_BEE_URL`, `HERMES_BEE_KEY`, or `HERMES_BEE_KEY_FILE`. The agent has full tool access, so keep the key private.
