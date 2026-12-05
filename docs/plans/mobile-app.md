# The new phone app

Status: plan. Tracked in [#80](https://github.com/Mahaveer86619/tether/issues/80). Replaces the archived Flutter app. Chats stay in the OpenCode mobile app; this app connects the phone to the tailnet and the hub, makes the phone a Tether node, and controls who may use it.

## Look

The reference is [FlClash](https://github.com/concord-net/FlClash): the same design language, with Tether's own content, name and icon.

- **Material You:** dynamic color from the wallpaper on Android 12 and later, with a fixed seed color elsewhere (warm orange). Light and dark themes, following the system by default.
- **Continuous corners** on cards, buttons and sheets, with large radii (20 to 24 dp). **Bottom sheets that snap** between heights for details and edits, instead of new pages wherever a sheet will do.
- **A dashboard of cards** the user can reorder and hide (the edit icon in the title bar): one hero status card, stat tiles with soft sparklines, a segmented control, toggle rows, and list cards. Status shows as pills ("Running", "Owner", "Elevated"); numbers are large with small units.
- **Adaptive layout:** a bottom bar on phones; a navigation rail on tablets and foldables; a sidebar with the dashboard as a grid on desktop windows, where the wide-only cards (marked *wide* below) appear.
- **Platform touches:** a Quick Settings tile that pauses or resumes the phone agent, and a persistent notification with the kill switch.

### Stack and license

- **Flutter**, like FlClash, so one codebase gives this look on Android and on the desktop. Everything phone control needs runs natively in a Kotlin Android plugin: foreground service, Android's installer, folder access, Shizuku, keystore.
- **FlClash is GPL-3.0.** We write our own widgets and theme to the same design language; that keeps Tether free to choose its license. Copying FlClash code or assets would make the app GPL-3.0. That is fine only if decided on purpose; Tether has no license file today.
- Do not run `dart format` on the app (the repo's rule for Dart code carries over).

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

A Dart pub workspace under `mobile/`, one package per concern; a package only depends on the ones listed before it:

| Package | Owns |
|---|---|
| `packages/core_model` | Dart types generated from `proto/` with buf (not committed; generated in the build) |
| `packages/core_hub` | hub REST and WebSocket client, retry and backoff, offline cache |
| `packages/core_tailnet` | Tailscale state: VPN up, own login; the tailnet-only rule |
| `packages/core_ui` | the design system: theme and tokens (dynamic color, seed, radii, continuous corners), `StatusHeroCard`, `StatTile` (value, unit, sparkline), `SegmentedControl`, `ToggleRow`, `ListCard`, `DataTable`, `Pill`, `SnapSheet`, the adaptive scaffold (bottom bar, rail, sidebar) |
| `plugins/tether_agent` | Flutter plugin with a Kotlin Android side: foreground service that connects to the hub as node kind `phone`, files, apps (installer or Shizuku), elevated mode, Quick Settings tile |
| `packages/feature_connect`, `feature_dashboard`, `feature_devices`, `feature_sharing`, `feature_activity`, `feature_tools`, `feature_settings` | one page each, with its own view model and tests |
| `apps/tether` | entry point, routing, dependency wiring |

Phone control rules and the hub side: [#80](https://github.com/Mahaveer86619/tether/issues/80).

## What the dashboard needs from the hub

- The phone agent's own state is local; the hub supplies the node list, the home device and round-trip times, grants, and the audit log.
- Transfer totals are counted by the phone agent and reported with its heartbeat, so other clients can show them too.
