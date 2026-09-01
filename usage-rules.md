# LiveViewUtils usage rules

Utilities for LiveView. Currently `LiveViewUtils.Process` — run a background process bound to
a LiveComponent's (or LiveView's) lifecycle, cleaned up automatically on unmount.

## LiveViewUtils.Process — component-scoped background processes

When a LiveComponent needs its own long-running process (a ticker, poller, worker, media
process, …), do **not** spawn a bare process — it leaks when the component unmounts. Use
`LiveViewUtils.Process`, which forwards messages back to the component and is stopped when
the component goes away.

- **Start:** `LiveViewUtils.Process.start_link(lv_pid, cid, setup_fn)`
  - `lv_pid` — the LiveView pid.
  - `cid` — the component's `@myself` (`%Phoenix.LiveComponent.CID{}`).
  - `setup_fn` — a 0-arity function run inside the new process to set it up.
- **Stop:** `LiveViewUtils.Process.stop(pid)`.
- **Incoming messages** to the process are delivered back to the component as
  `{:live_component_process, message}` via LiveBite's message passing — handle them in your
  `handle_message/2`.
- Implement the `handle_terminate/1` callback for cleanup on shutdown.

Requires `live_bite` (used for delivering messages back to the component).
