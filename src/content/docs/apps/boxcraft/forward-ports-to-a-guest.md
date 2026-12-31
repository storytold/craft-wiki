---
title: Forward ports to a guest
description: Choose a network mode for a BoxCraft machine and add port forwarding rules so your computer can reach a service in the guest, such as SSH or a web server.
sidebar:
  order: 16
type: guide
category: Connect and share
summary: Pick a network mode and reach a guest's SSH or web server from your computer.
cover: https://media.craft.wiki/boxcraft/port-forwarding-1f79e0deda94.webp
parent: workflows
---

A new machine uses NAT: the guest can reach the internet through your computer, but nothing can reach the guest. This guide shows how to choose a network mode and how to add port forwarding rules, so that your computer can connect to a service inside the guest, such as SSH or a web server.

## Choose a network mode

1. Power the machine off.
2. Open **Settings** (**Ctrl+S**, or **⌘S** on a Mac) and choose **Network**.
3. Pick a mode, then choose **Save changes**.

![The Network category of Machine settings with the modes Disconnected, NAT, Host-only, Internal, Bridged and Named network, the network card choice, and a Port forwarding section that lists two rules](https://media.craft.wiki/boxcraft/settings-network-68f742842063.webp)

| Mode | What the guest reaches |
| --- | --- |
| **Disconnected** | Nothing. The machine has no network adapter. |
| **NAT** | The internet, your local network and your computer. Your computer reaches the guest through port forwarding. |
| **Host-only** | Nothing outside. Your computer reaches the guest through port forwarding. |
| **Internal** | Only the other Internal guests of this library. |
| **Bridged** | Your local network, through a bridge or switch your computer already has. BoxCraft never creates one. |
| **Named network** | A virtual network defined for the library, with its own subnet. **Virtual networks…** on the same page manages them. |

A line under the choices describes the selected mode. Not every mode exists on every host: Host-only and Internal are for disks QEMU runs, and a choice that is off says why. The mode takes effect the next time the machine starts from its disk. Sessions started from an ISO are always offline. Guided setup is offline too, unless a recipe has to download packages and you agree.

**Network card** is **Intel e1000** by default. Choose **AMD PCnet** for DOS and other systems from before about 2001 that have no e1000 driver.

## Add a port forwarding rule

A rule connects a port on your computer to a port in the guest. This example forwards port 2222 on your computer to the guest's SSH port, 22, and port 8080 to the guest's web server on port 80.

1. Power the machine off.
2. Select it and choose **Port forwarding…** on its page, in the **Machine** menu, in its right-click menu or in **Settings › Network**.
3. Choose **Add rule**.
4. Pick **TCP** or **UDP**. SSH and web servers use TCP.
5. Type the port on your computer in the first field (`2222`) and the guest's port in the second (`22`).
6. Choose **Add rule** again for the web server: **TCP**, `8080` and `80`.
7. Choose **Save rules**.

![The Port forwarding page of a machine with two TCP rules: 127.0.0.1 port 2222 to guest port 22, and 127.0.0.1 port 8080 to guest port 80. Below them are Add rule, the count 2 of 32 rules, Save rules and Cancel](https://media.craft.wiki/boxcraft/port-forwarding-1f79e0deda94.webp)

| Rule part | Allowed values |
| --- | --- |
| Protocol | **TCP** or **UDP** |
| Port on your computer | 1024 to 65535. Each protocol and port pair can be used once per machine. |
| Guest port | 1 to 65535 |
| Rules per machine | Up to 32 |

**Remove** deletes a rule. The page saves on its own, separately from **Machine settings**.

## Connect to the guest

1. Start the machine from its disk and wait until the service in the guest is running.
2. Connect to `127.0.0.1` and the port on your computer. For the example rules:

```sh
ssh -p 2222 user@127.0.0.1      # the guest's SSH server
curl http://127.0.0.1:8080/     # the guest's web server on port 80
```

Rules listen on your computer's loopback address only, so other computers on your network cannot use them. The machine's page shows the state under **Network**: the planned mode with the number of rules, and whether they are active.

## When a rule does not work

- **The machine was running when you saved.** Rules apply at the next start from disk, not to a running guest.
- **The port is taken.** If another program or guest already uses the port on your computer, the start is refused and the message names the port and its rule. Choose another port.
- **The mode keeps rules inactive.** Rules work with NAT and Host-only. Disconnected, Internal and Bridged keep them saved but inactive.
- **The disk's engine does not support it.** Port forwarding works for disks QEMU runs: on Linux `x86_64`, and for a QEMU disk on an Apple silicon Mac. A disk run by Apple Virtualization or Hyper-V keeps its rules inactive and says why.
- **Nothing listens in the guest.** Check that the service is running in the guest and that the guest's own firewall allows it.

From the command line, `boxcraft-cli forward UUID --rule tcp:2222:22 --rule tcp:8080:80` replaces the whole list, `boxcraft-cli forward UUID` shows it and `--clear` removes every rule. The command is named `boxcraft-nightly-cli` in the nightly `.deb` and `.rpm` and needs a `flatpak run` prefix in the Flatpak: see [Use the command line](/apps/boxcraft/workflows/#use-the-command-line).

## Related guides

- [Change a machine's settings](/apps/boxcraft/change-machine-settings/)
- [Share folders and the clipboard](/apps/boxcraft/share-folders-and-clipboard/)
- [Use the console](/apps/boxcraft/use-the-console/)
