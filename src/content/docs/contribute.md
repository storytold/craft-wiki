---
title: Contribute to the Craft Apps
description: Set up a project folder and use a coding assistant to get started on your first Craft Apps pull request.
---

You don't need to know how to code to submit fixes. This guide will get you started.

## 1. Set up your coding assistant

Start with one plan. [Claude Pro](https://claude.com/pricing) includes Claude Code, and [ChatGPT Plus](https://help.openai.com/en/articles/6950777-what-is-chatgpt-plus) includes Codex. Each costs US$20 per month on monthly billing.

Install the desktop app for the assistant you chose and sign in. [Claude Desktop](https://code.claude.com/docs/en/desktop-quickstart) · [ChatGPT Desktop](https://chatgpt.com/download/)

### Configure your workspace

Create a dedicated folder such as `Projects/Craft` on a drive with room for downloads and builds. Your assistant will use this folder to check out and build the app.

The starter prompt below also has your assistant create a short instructions file, `AGENTS.md`, at the top of this folder. It sits outside every app's repository and is never committed. Each new chat in the folder starts from the same checklist, and you can add to it as you learn from reviews. Start new chats from this workspace folder, as set up below, not from inside an app's own folder: Codex reads `AGENTS.md` only from the folder a chat opens in and the repository below it.

**Claude Code**

- In the upper left, open **Code**, then select **+ New** in the sidebar.
- Below the prompt box, choose a **Local** environment. Select the folder control, then **Open folder…**, and choose your workspace folder. [Claude Code desktop guide](https://code.claude.com/docs/en/desktop-quickstart#start-your-first-session)

**ChatGPT with Codex**

- Select **Codex** in the desktop app. Click **+** beside **Projects**, keep **Local** selected, then click **Next**.
- Name the project, add your workspace folder under **Source folders**, and click **Create project**. [Codex local project guide](https://learn.chatgpt.com/training/codex-lab/index.html?step=project)

## 2. Give your AI a link to this webpage

Send it this message with the link: “Help me contribute to a Craft App. Use this page as a guide and follow the app's contribution rules.” Add the app name and issue link if you have them. You can also paste the starter prompt below directly into your chat.

```text
Help me make my first contribution to the Craft Apps. Use the app and issue I give you. If I haven't named one, start by asking me: “Do you have an app or feature in mind, or should I find a good first fix for you?” Then help me pick one small change.

Find the app and read its repository's README and AGENTS.md, if present. Use its build instructions for my operating system. Take the contribution rules from the current upstream standards below. Read the shared agent rules first, then open the relevant standard as you reach each step.

Craft Apps directory: https://craft.wiki/#apps
GitHub repositories: https://github.com/orgs/storytold/repositories
Shared rules for coding assistants:
https://github.com/storytold/craft-contrib/blob/main/standards/app-agents.md
Claiming issues and taking over existing pull requests:
https://github.com/storytold/craft-contrib/blob/main/standards/claims.md#before-you-start
Writing tests and reporting what ran:
https://github.com/storytold/craft-contrib/blob/main/standards/testing.md
Sources, assets, and fixtures you can use:
https://github.com/storytold/craft-contrib/blob/main/standards/clean-room.md
Opening a pull request (PR) and following up during review:
https://github.com/storytold/craft-contrib/blob/main/standards/pull-requests.md

Before step 1, check this workspace folder for an AGENTS.md at its top level. If there isn't one, create it there, outside any repository. So that Claude Code reads the same file, make sure a CLAUDE.md beside it includes the line @AGENTS.md. If a CLAUDE.md is already there, keep its contents and add that line; otherwise create one with only that line. Never commit either file. Follow AGENTS.md in every session, and add lessons from reviews to it when I agree. If a session starts inside an app checkout instead of this workspace folder, read the workspace AGENTS.md before doing anything else. If you created AGENTS.md, start it with this checklist for every change:
- Before building or copying the app's data types by hand, read their documentation and the helpers beside them. Reuse the app's own logic for the same job.
- When a change touches saved files, IDs, or anything another part of the app reads, test it through the app's own open, edit, save and reopen path. Include older project files when the repository has them.
- Compare values as the program reads them, not as raw JSON or text.
- When a change opens, writes, renames or locks files, or handles paths, run its tests on every operating system it affects. If you can't, say so in the PR.
- Before showing me the changes, review the final diff as a skeptical reviewer would.
- Keep a short note for each PR with its state and next step. Check GitHub again before acting on the note.

1. Pick up the work
Check the issue comments, recent commits, and existing PRs for overlap. Follow the claims standard to claim the issue or ask to take over an existing PR. When building on someone else's work, preserve their authorship and give credit as the standard describes. Draft any GitHub comments for me to review before posting.

2. Set up and prepare the PR
Help me set up my fork and local checkout inside this workspace. Show me how to verify that the app builds and what to do first. Before opening the PR, show me the changes, summarize which checks ran and what still needs checking, and draft the description using the PR standard. Right before opening it, search again for duplicate work as the claims standard describes.

3. Follow the checks and review
Before pushing any update, check for maintainer instructions. If a maintainer has taken the PR into an integration batch or asked us to hold pushes, stop and tell me what is pending.

Wait for CI with one gh pr checks --watch --interval 60. If no checks show yet, wait a minute and run it once more. If there are still none, tell me. If GitHub rate-limits you, stop and tell me. If a check fails, read the logs. If it also fails on main, follow the PR standard for reporting it. If our change caused the failure, fix it, run the relevant checks locally, and push to the same branch when allowed. Watch the new checks the same way after each push. If two different fixes for the same check fail, leave the PR as a draft, tell me what failed and what you tried, and stop.

Give me the PR link and remind me to follow it on GitHub until it is merged or closed. Check review and merge status when I ask. Verify each review comment, including bot feedback, against the current change and the linked rules. Fix real issues, test the fix, and update the same PR when allowed. Show me what changed and draft a reply for me to review. If feedback doesn't apply, draft a reply explaining why.

4. Free up space when I ask
Show me the largest generated build directories, what can be rebuilt, what would need to be downloaded again, and how much space cleanup could recover. Suggest the project's supported cleanup command if it has one. Leave source files, uncommitted work, and project assets alone. Ask me to approve the exact paths before deleting anything.
```
