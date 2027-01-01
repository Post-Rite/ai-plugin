# PostRite plugin

Plan your week, answer comments and read your results in your brand's voice, working from your own PostRite account.

[PostRite](https://postrite.app) is a social media management platform. This plugin connects your AI assistant to it and adds skills that know how to use it well. You answer a few questions about the brand once, and then ask for the work in plain words.

## What you can ask

- **Set up the brand:** "Set up my brand for PostRite. We sell handmade ceramics to people furnishing their first home."
- **Plan the week:** "Plan my next week of posts from what worked last month and leave them as drafts."
- **Answer comments:** "Show me the comments waiting for an answer and suggest replies."
- **Get the report:** "How did our accounts do in the last seven days, and what should we try next?"

| Skill | What it does |
| - | - |
| `brand-setup` | Asks what you sell, to whom, how you talk and what you never say, and writes a brand profile for you to keep |
| `plan-week` | Reads your results and free time slots, writes the posts and saves them in PostRite as drafts |
| `answer-comments` | Reads comments and messages, suggests replies and sends only the ones you approve |
| `weekly-report` | Sums up the last seven days, what worked and what to try next |

## You stay in control

- Posts are saved as drafts. You review, schedule or discard them in PostRite.
- A reply to a comment or message is sent only after you read it and approve it.
- In a recurring task, the plugin saves drafts and suggests replies. It does not send replies.

These are instructions that the assistant follows. Your assistant's own permission prompts and the switches in PostRite still apply, and we recommend keeping approval on for the tools that publish or reply.

## Before you start

1. You need a PostRite account with at least one connected social account. Saving drafts and replying need an active plan or trial, and a role in the organization that allows it. Reading still works without an active plan.
2. The owner of the PostRite organization turns on **Remote MCP access** under Settings, Organization, General, AI Assistants.
3. To work with comments and messages, the owner also turns on **Let AI assistants answer comments and messages** in the same place.
4. Install the plugin, connect PostRite when asked, choose the organizations and approve the access.

The [connection guide](https://postrite.app/docs/connect-ai-assistants) explains each step.

## Where it works

The same skills work in Claude and in ChatGPT. Claude reads `.claude-plugin/plugin.json` and `.mcp.json`. ChatGPT reads `plugin.json` and `mcp.json`. Both use the `skills` and `assets` folders and connect to the same server.

## Where your brand profile lives

The profile is a text file named `postrite-brand-profile.md`. It is yours, and the plugin does not store it in PostRite. Keep it in the files of a project in your assistant, or in the folder you work from, so that it is there next time. If it is only in one conversation, attach it again in the next.

## Recurring work

If your assistant supports scheduled tasks, you can ask it to plan the week every Monday or to prepare reply suggestions every day. The schedule belongs to your assistant and may need a paid plan. Give the task access to your brand profile and name the PostRite organization when you have more than one.

## What it runs, sends and reads

- The plugin contains text instructions and the address of one server, `https://mcp.postrite.app/mcp`. The ChatGPT package also names PostRite's sign-in addresses on `api.postrite.app`. It has no scripts, no hooks and no tracking.
- It opens your brand profile, looking only for files named `postrite-brand-profile`, in the files you attach, your project or your working folder. What the profile says shapes the drafts and replies that go to PostRite. It does not read past conversations or the assistant's memory.
- Through that server it reads the data you authorize: organizations, connected accounts, posts, media, results and, when enabled, comments, messages and saved replies.
- It sends PostRite the drafts it writes and the replies you approve. PostRite delivers approved replies to the social network.
- Opening the comments inbox makes PostRite start, or keep, importing comments for that organization, as it does when you open the inbox in the app.
- You sign in to PostRite in your browser. The plugin never sees your password, and you can revoke access at any time under Settings, Account, Connected AI assistants.

See the [privacy policy](https://postrite.app/privacy) and the [terms](https://postrite.app/terms).

## Help

Questions and support: [postrite.app/docs/faq](https://postrite.app/docs/faq). Found a problem in the skills? Open an issue in this repository.

## License

Copyright 2027 PostRite. The contents of this repository are available under the [Apache License 2.0](LICENSE). The PostRite name, logo and mascot, including the icon in this repository, are not covered by that license and remain the property of PostRite.
