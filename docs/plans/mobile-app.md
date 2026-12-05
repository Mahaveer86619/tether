# The new phone app

Status: plan. Tracked in [#80](https://github.com/Mahaveer86619/tether/issues/80). Replaces the archived Flutter app. Chats stay in the OpenCode mobile app; this app connects the phone to the tailnet and the hub, makes the phone a Tether node, and controls who may use it.

## Look

A card dashboard, like a network or proxy client's status screen: one hero status card, stat tiles with small sparklines, a segmented control, toggle rows, and lists in rounded cards.

- **Phone:** dark theme with a warm orange accent, a title bar with an edit or settings icon, cards in one scrolling column, and a bottom bar of four tabs.
- **Tablet, foldable, desktop window:** light theme with a blue accent, a left navigation rail, and the same cards in a grid, with the wide-only cards added (marked *wide* below).
- Both themes ship. Cards have large radii (20 to 24 dp); status shows as pills ("Running", "Owner", "Elevated"); numbers are large with small units; charts are soft lines with a faint fill.

## Navigation

Bottom bar (rail when wide): **Dashboard · Devices · Sharing · Activity**. **Tools** and **Settings** open from the title bar on the phone; on wide screens they sit in the rail.

## Dashboard

| Card | Shows | Acts |
|---|---|---|
| **Status** (hero) | Phone agent state pill (Running, Paused, Waiting for Tailscale), the phone's node name and tailnet address, role pills (Owner, Elevated), run time, the hub's name and version | Large round pause and resume button: the kill switch, which stops the agent at once |
| **Transfer** | Two tiles, Upload and Download: what the agent sent and received for your devices, current rate, a sparkline and today's total | Tap for the Activity list filtered to file transfers |
| **Access mode** | Segmented control: **Owner only · Shared · Off** | Off refuses every command; Shared also lets teammates in with their grants |
| **Toggles** | Phone agent (shield icon), Elevated mode (Shizuku), Confirm destructive actions | Each toggle explains itself and shows a warning while off or unsafe |
| **Home device** | Your always-on device: online or offline (since when), round-trip time to the hub and to the home device | Tap for its detail in Devices |
| **Storage** (*wide*) | Granted folders and space used, like a memory card | Manage folders |
| **Recent commands** (*wide*) | Table: source device, action, target, result, size; tabs for commands, transfers and refusals | Tap a row for its audit entry |
| **Devices** (*wide*) | Short list: name, OS, online | Open Devices |

## Pages

- **Devices:** every node with its OS, online state, hardware and jobs. Choose the home device. Device detail shows the smoke check result and when it was last seen.
- **Sharing:** teammates (by Tailscale login), each with scopes (`files:read`, `files:write`, `apps:install`, `apps:remove`, `shell`), a time window and days. Add, edit, revoke. A grant's history is one tap away.
- **Activity:** the audit log of this phone and of the grants you gave: filter by device, person, action and result.
- **Tools:**
  - Pair a new device: a one-time code, a QR code and the bootstrap command to copy.
  - Run a smoke check on a device.
  - Browse granted folders.
  - Installed apps.
  - Set up elevated mode, step by step.
- **Settings:** connection (the hub found through the Tailscale app, re-pair), Tailscale status, theme and accent, notifications, security (biometric lock, reset the device token), updates, about, export diagnostics.
- **First run:** check that the Tailscale app is installed and connected → find the hub → pair → ask for each permission with its reason → Dashboard.

## Building blocks

Shared components in `:core:ui`, built once: `StatusHeroCard`, `StatTile` (value, unit, sparkline), `SegmentedControl`, `ToggleRow`, `ListCard`, `DataTable`, `Pill`, `SectionCard`. One feature module per page: `:feature:dashboard`, `:feature:devices`, `:feature:sharing`, `:feature:activity`, `:feature:tools`, `:feature:settings`, `:feature:connect`. Module list and rules: [#80](https://github.com/Mahaveer86619/tether/issues/80).

## What the dashboard needs from the hub

- The phone agent's own state is local; the hub supplies the node list, the home device and round-trip times, grants, and the audit log.
- Transfer totals are counted by the phone agent and reported with its heartbeat, so other clients can show them too.
