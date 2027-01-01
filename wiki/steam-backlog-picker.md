---
title: Steam Backlog Picker
updated: 2027-01-01
tags: [product, market-research, games, competition]
sources: [../sources/steam-backlog-apps-2027-01.md]
---

# Steam Backlog Picker

Question: is it worth building an app that imports a Steam library and playtime, then picks one unplayed game for today?

Answer: no. The same idea already exists for free many times over, including in Steam itself and in Japanese.

## Competition

| Kind | Examples | What they already do |
| --- | --- | --- |
| Steam | Play Next | recommends owned games in the library |
| Free, Japanese | Game*Shelf, ツミナビ, Steam積みゲー消化 | import, then suggest the next game |
| Free, English | MyBacklog, EvoMara, What2PlayNext | pick by mood, some by time and energy, with reasons |
| Paid | Backlog Shuffle from $2.50 a month, NXTO about $3 a month | mood and time, launch in one click; AI picks |
| AI | two open source MCP servers | analyse the backlog; one ranks picks |

Mood, free time, reasons and launching the game are all taken, so polish would be the only difference.

## Reasons to pay

Weak. Two sellers charge about $3 a month, but neither publishes paying users, and the free tools cover the core task.

## Steam connection

- Playtime is available: Valve's wiki lists total and two-week minutes. The user's game details must be public.
- The API terms have no clause on paid apps. They allow passing data to end users for personal use. The Subscriber Agreement limits
  Steam itself to non-commercial use, and how that applies to a paid API app is unclear, so Valve would have to be asked.
- Valve may end access at any time without notice, which would stop the whole product.

## Related

- [Movie Watching Apps in Japan](./movie-watching-apps.md) — another hobby where deciding what to do next is crowded
- [Open App Search Across Genres](./open-app-search.md) — the wider search for uncovered ideas
- [Steam Complaint-Driven Game Ideas](./steam-complaint-driven-game-ideas.md) — rebuilding flawed Steam games, none passed
