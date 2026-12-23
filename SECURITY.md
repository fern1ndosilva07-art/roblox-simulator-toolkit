# Security notes

- Currency and progression are changed on the server, never trusted from a client payload.
- The click remote accepts no client-supplied reward amount.
- The server applies a simple cooldown. For production games, consider additional rate limits and abuse monitoring.
- Never expose DataStore keys or secrets in client code.
- This sample data layer is intentionally small. It does not implement session locking, migrations, or robust retry queues; use a tested profile solution for important live-game economies.
