# Devices

The hub keeps the device registry: every machine running a Tether agent, what state it is in, and what it can do. Everything in it is state the hub already holds from its agents' connections, so listing devices never waits on another program.

## State

Each node (`NodeStatus`) has a `state`:

| State | When |
|---|---|
| `catching up` | The agent has just connected and is bringing the hub up to date with what changed while it was away (today: its session history; with workspace sync, its files too). It ends when the agent sends `HistorySynced`, or after 2 minutes for an agent that never does. Agents older than 0.17.0 skip it. |
| `online` | Connected and up to date. |
| `offline` | No connection. Set when the agent's WebSocket closes, and for every node when the hub starts, until its agent reconnects. |

`online` stays on the wire for older clients: it is true unless the state is `offline`.

The agent sends an empty `Heartbeat` frame every 15 seconds. The hub moves the node's `last_seen_ms` on each one and writes it to the store at most once a minute, so after a hub restart a node shows when it was last seen. A heartbeat from a node marked offline brings it back online. Hubs before the registry ignore agent heartbeats.

Hardware (`gpus`, `memory_bytes`, `cpus`), `capabilities`, `checks`, `agent_version` and `claude_version` come from the agent's `NodeStatus` reports, as before. Every change goes to every client as a `node_status` frame, filtered by who may see the node (see [security.md](security.md#users)); `Welcome.nodes` carries the same list.

## Tailscale

The hub reads `tailscale status` in the background every 5 minutes, and once after each pairing. From it the hub keeps:

- each node's machine name (`tailnet_name`), for the registry and for job addresses ([jobs.md](jobs.md));
- the list used by `-trust-tailnet` ([security.md](security.md)).

No request reads Tailscale. A node's state never comes from Tailscale: a machine can be on the tailnet with its agent stopped.

`GET /api/v1/tailnet` returns the registry as `Tailnet`. Each node the caller may see is placed on its machine from the last read (or listed on its own when it isn't on the tailnet), with its `state`, last seen and the apps connected from it. The admin also sees the tailnet's other machines. `error` says when the last read failed; the nodes are listed anyway.

`GET /api/v1/devices` is a different list: the paired tokens, for revoking.
