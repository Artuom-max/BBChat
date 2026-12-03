# BBChat

A small client-side chat for Roblox script executors. Messages are shared between everyone running the script, no matter which game they are in.

## Usage

Run this in your executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Artuom-max/BBChat/main/main.lua"))()
```

A chat window opens. Type a message and press Enter or click the send button.

- **Drag** the window by its header.
- **_** minimizes the chat into a round button. Tap the button to bring the chat back, or drag it to move it.
- **X** closes the chat.

## Files

| File | What it does |
| --- | --- |
| `main.lua` | The interface and the glue code. This is the file you run. |
| `codechat.lua` | The chat logic: sending messages, polling for new ones, retries. |

## How it works

BBChat has no game server of its own. Messages are stored as JSON on an external server and fetched by the script every 1.5 seconds. If the server is unreachable, the script slows down automatically and recovers on its own.

Messages are shown as plain text only, and nothing received from the server is ever executed.

## Want to make your own?

Want to build a chat like this yourself? [Open an issue](https://github.com/Artuom-max/BBChat/issues/new) in this repository to contact the owner and ask how it is made.

## Notes

- Chat names are your Roblox usernames, taken automatically. There is no separate registration or login, and names are not verified, so they can be faked.
- Requires an executor that provides an HTTP request function (`request`, `http_request` or `syn.request`).
- Using script executors in Roblox is against the Roblox Terms of Use and can get an account banned. Use it at your own risk.
