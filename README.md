# Battleship Online

![Battleship Online](https://battleship.hackatoa.com/og.svg)

Classic naval strategy in your browser — place your fleet and hunt the enemy. Play solo vs AI or challenge a friend in real-time multiplayer.

**▶ Play at [battleship.hackatoa.com](https://battleship.hackatoa.com)**

## Features

- **vs AI** — three difficulty levels (Easy, Medium, Hard)
  - Easy: random shots
  - Medium: hunt/target mode — pursues hits
  - Hard: probability-density map (finds high-value targets)
- **Real-time multiplayer** — share a room link
- Standard 10×10 board, 5 ships (Carrier, Battleship, Cruiser, Submarine, Destroyer)
- No account or download required

## How to play

1. Place your ships on the board
2. Take turns calling shots — first to sink the enemy fleet wins!

## Tech stack

- Node.js + Express + Socket.io
- Vanilla HTML/CSS/JS
- Docker + GitHub Actions (manual candidate publishing in this fork)

## Testing a build from this fork

Run **Publish Battleship candidate** from the Actions tab on `main`.
It runs the game tests and a container smoke test before publishing an image
to `ghcr.io/opgrsankkar/battleship` as `candidate-<full-commit-sha>`.
The workflow never pushes `latest` or deploys to a host.

To try a candidate locally (authenticate with GHCR first if the package is
private), replace the example tag with the one shown in the workflow run:

```bash
docker run --rm -p 127.0.0.1:3025:3025 ghcr.io/opgrsankkar/battleship:candidate-YOUR_FULL_COMMIT_SHA
```

Then open http://127.0.0.1:3025. No database is needed to play; the leaderboard
is disabled without a separately configured database. The upstream play link
above is not a deployment of this fork.

---

Part of [Hackatoa Games](https://games.hackatoa.com) · [Buy me a coffee](https://buymeacoffee.com/hackatoa)
