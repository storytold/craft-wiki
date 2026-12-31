---
title: Tune how builds are checked
description: Set when a build is good enough, how many rounds of fixes it may take, how many builds run at once and what a game may spend on generated art.
sidebar:
  order: 16
type: guide
category: Modes and settings
summary: Set the likeness goal, the rounds of fixes, parallel builds and the art budget.
cover: https://media.craft.wiki/craft-anything/settings-builds-fcb17661eca1.webp
parent: workflows
---

After the first build, Craft Anything checks the result against the original and has the builder fix what doesn't match, round after round. This guide goes through **Settings → Builds**, which decides when that stops, how much it compares and how many projects build at the same time.

## Open the Builds page

1. Open Settings: **Settings** at the bottom of the sidebar, the gear in the title bar in Advanced mode, or **Ctrl+K** (**Cmd+K** on a Mac) and then **Settings**.
2. Choose **Builds** on the left.

![Settings open on the Builds page: Good enough at 90 %, Refining rounds at 6, Website pages at 4, Match my pictures with the switch Use as a goal off, Accessibility floor with the switch Hold to the floor off, and Builds at once at 2](https://media.craft.wiki/craft-anything/settings-builds-fcb17661eca1.webp)

## Decide when a build is done

| Setting | Starts at | What it does |
|---|---|---|
| **Good enough** | 90 % | How alike a rebuild must look to the original before refining stops. |
| **Refining rounds** | 6 | At most this many rounds of fixes after the first build. |

Refining stops at whichever comes first: the build is good enough, or the rounds are used up.

- For a quick first result, lower **Refining rounds**. Each round is more work for your coding agent, so fewer rounds also bound what a build uses.
- For a closer match, raise **Good enough**. The build then keeps refining for longer, up to the number of rounds.

On the command line, `rebuild` has its own `--rounds` option, which starts at 2 and does not follow this setting.

## Decide how much is compared

| Setting | Starts at | What it does |
|---|---|---|
| **Website pages** | 4 | How many other pages of a website are studied and compared, besides the one you gave. |
| **Match my pictures** | Off | For apps and games. With **Use as a goal** on, the build keeps refining until it looks alike enough to your pictures. Off, the likeness to your pictures is only reported. |
| **Accessibility floor** | Off | For websites. With **Hold to the floor** on, every page must give its controls a name, give its pictures an `alt` attribute and say its language, even where the original doesn't. It is a floor, not an accessibility audit. |

## Run more than one build

**Builds at once** starts at 2. It is how many projects may build at the same time. A build you start beyond that waits its turn.

## Check the space pinned builds take

**Pinned builds** shows the total size of the builds you pinned. [Keep a build](/apps/craft-anything/workflows/#keep-a-build) explains pins and how to remove one.

## Set the budget for generated art

The rows under **Generated art (games)** apply to games that have their pictures and 3D models generated. Generated art is optional and is paid from your own fal.ai account; [Recreate a game](/apps/craft-anything/workflows/#recreate-a-game) says how to turn it on.

| Setting | Starts at | What it does |
|---|---|---|
| **Budget for a new project** | $5 | What a new game may spend on generated pictures and 3D models before you're asked. Each project keeps its own budget once it exists, so a change here applies to new projects. |
| **Picture model** | Nano Banana Pro | What pictures and textures are made with. |

## Related settings

- **Settings → Safety** decides what the builder may do without asking. See [Choose what the builder may do](/apps/craft-anything/workflows/#choose-what-the-builder-may-do).
- **Settings → AI** chooses which AI builds. See [Build with another AI](/apps/craft-anything/workflows/#build-with-another-ai).
- [Decide how far it refines](/apps/craft-anything/workflows/#decide-how-far-it-refines) covers what each project reports about its time, tokens and cost.

## Related

- [Change the mode, theme and language](/apps/craft-anything/change-mode-theme-and-language/)
- [Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/)
- [Workflows](/apps/craft-anything/workflows/)
- [Troubleshooting](/apps/craft-anything/troubleshooting/)
