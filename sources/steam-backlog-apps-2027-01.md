# Source: Steam backlog pickers and Steam Web API terms (January 2027)

Read on 2027-01-01 through search and a fetch tool that returned summaries, some from stored copies. Prices and features are
the sellers' own statements unless noted.

## Pickers that read a Steam library

- Steam Play Next: recommends owned games inside the library; left Steam Labs by May 2020
  (https://www.pcgamer.com/steams-play-next-feature-is-ready-to-drop-some-recommendations). Current state not checked.
- Game*Shelf, run by IID: free; since 2026-12-01 suggests the next game from unplayed ones by taste or at random
  (https://www.gamespark.jp/article/2026/12/14/176105.html).
- ツミナビ: free; backlog tower, taste analysis, suggests the next game; spread on social media in January 2026
  (https://automaton-media.com/articles/newsjp/steam-20260108-400869/).
- Steam積みゲー消化 (https://steam-game-picker.vercel.app/): "one for today" and mood modes; no price shown, Amazon ads.
- Dustpile: free swipe sorting; title and search text only.
- What2PlayNext (https://what2playnext.com/): one game by mood, with the reason; no paid tier described.
- MyBacklog (https://mybacklog.co/): free; mood, energy and time.
- EvoMara (https://evomara.app/steam-backlog): free; three picks with reasons.
- NXTO (https://nxto.app/faq): free picker; AI picks $0.99 for 10, or about $3 a month.
- Backlog Shuffle (https://backlogshuffle.com/): mood and time window, one-click launch; free to 100 games, then $2.50 a month on
  the yearly plan. No user numbers.
- A list of 21 backlog trackers marks 14 as free; paid ones with a price start at $2.99 to $4.99 a month
  (https://vgkami.com/best/game-backlog-trackers/, a review site that may be paid by brands).
- MCP: mcp-server-steam-backlog suggests picks with scores, MIT (https://glama.ai/mcp/servers/SDNick484/mcp-server-steam-backlog);
  steam-mcp analyses backlog, MIT, 10 stars (https://github.com/Sarg338/steam-mcp).

## Steam Web API

- Terms (https://steamcommunity.com/dev/apiterms): free; data may go "to end users for their personal use via your Application";
  100,000 calls a day; privacy policy required; no implied endorsement; Valve may end use "at any time for any reason, without
  notice". No clause on charging users was found.
- Steam Subscriber Agreement (https://store.steampowered.com/subscriber_agreement/): Content and Services are for "personal,
  non-commercial use". Whether this reaches an app built on the Web API is not stated.
- GetOwnedGames returns games "if their owned games/game details are visible to you"
  (https://partner.steamgames.com/doc/webapi/IPlayerService). That page does not list response fields.
- Valve's developer wiki lists playtime_forever and playtime_2weeks in minutes, for public profiles
  (https://developer.valvesoftware.com/wiki/Steam_Web_API).
- News from April 2018 reported that game libraries became hidden by default (title only,
  https://technology.inquirer.net/74790/steam-turns-user-profiles-private-default). Steam's own privacy page did not load.
