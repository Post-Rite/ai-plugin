# PostRite plugins for AI assistants

[PostRite](https://postrite.app) is a social media management platform. These plugins connect your AI assistant to your own PostRite account and add skills that plan your week, suggest replies to comments and report your results in your brand's voice.

Each folder is a complete plugin:

- [`claude`](claude): the plugin for Claude. Its [README](claude/README.md) explains what you can ask, what you need before you start, and everything the plugin reads and sends.
- [`chatgpt`](chatgpt): the package for ChatGPT, with the same skills.

## Changing a skill

Both folders hold their own copy of the skills, and the copies must stay the same. Edit `claude/skills`, copy the change to `chatgpt/skills`, and run `scripts/package-chatgpt.sh`. It stops when the copies differ, and otherwise builds the ZIP file for ChatGPT.

## License

Copyright 2027 PostRite. The contents of this repository are available under the [Apache License 2.0](LICENSE). The PostRite name, logo and mascot, including the icons in this repository, are not covered by that license and remain the property of PostRite.
