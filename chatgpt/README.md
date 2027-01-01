# PostRite for ChatGPT

The package behind the PostRite plugin in ChatGPT. It has the same four skills as the [Claude plugin](../claude/README.md), and reads and sends the same data through the same server.

- `plugin.json`: the listing, the review test cases and the release notes.
- `mcp.json`: the address of PostRite's server, `https://mcp.postrite.app/mcp`, and PostRite's sign-in addresses on `api.postrite.app`.
- `assets`: the icon.
- `skills`: a copy of `claude/skills`.

The package has text and one image. It has no scripts, no hooks and no tracking.

Run `scripts/package-chatgpt.sh` from the repository root to build the ZIP file.
