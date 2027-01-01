# Steam games that sell despite negative reviews (raw notes, read 2027-01-01)

Read through a fetch tool that returns extracts, not raw pages. Some pages were stored copies from October to December 2026.
Curl to Steam and SteamSpy is refused by the session network, so no full export was taken.

## Method and limits

- SteamSpy tag lists (`steamspy.com/api.php?request=tag&tag=<tag>`): 51 tags asked, 7 returned nothing (Idler, Clicker, Programming,
  Utilities, God Game, Gambling, Turn-Based Tactics). Long lists were read only in part. Filter: usually 300 or more reviews and 20% or more negative.
- Owner figures are SteamSpy estimates, given as ranges. They include bundles and giveaways and are not sales.
- Complaints: the ten top-rated negative reviews shown at `steamcommunity.com/app/<id>/negativereviews/`, English except Draw & Guess and Richman 4
  (six shown for Richman 4). 27 games read. Two more (Despotism 3k, Do Not Feed the Monkeys 2099) sit behind a content gate.

## Counts (SteamSpy positive / negative, estimated owners)

| App id | Game | Positive | Negative | Owners (estimate) |
| --- | --- | --- | --- | --- |
| 470220 | UNO | 29545 | 12780 | 2M-5M |
| 1483870 | Draw & Guess | 26642 | 5175 | 2M-5M |
| 428690 | Youtubers Life | 10682 | 3060 | 500k-1M |
| 718670 | Cultist Simulator | 10292 | 2711 | 500k-1M |
| 415200 | Motorsport Manager | 10610 | 988 | 500k-1M |
| 403190 | Planetbase | 7859 | 1993 | 1M-2M |
| 606800 | Startup Company | 4746 | 1116 | 200k-500k |
| 785740 | This Is the Police 2 | 4650 | 1507 | 500k-1M |
| 598330 | SimAirport | 3103 | 810 | 500k-1M (200k-500k in a November copy) |
| 929010 | Swag and Sorcery | 1728 | 1460 | 500k-1M |
| 344850 | Big Pharma | 1458 | 425 | 200k-500k |
| 334420 | Out There: Omega Edition | 1274 | 416 | 200k-500k |
| 911430 | Good Company | 1263 | 450 | 200k-500k |
| 2059810 | Richman 4 | 1240 | 423 | 100k-200k |
| 2118810 | Breachway | 1103 | 374 | 50k-100k |
| 501320 | The Shrouded Isle | 1030 | 430 | 200k-500k |
| 797400 | Railroad Corporation | 1028 | 359 | 200k-500k |
| 1612770 | Sweet Transit | 796 | 347 | 100k-200k |
| 2094910 | Pile Up! | 718 | 255 | 100k-200k |
| 936500 | Transport INC | 697 | 273 | 200k-500k |
| 377900 | Empire TV Tycoon | 689 | 189 | 200k-500k |
| 2116060 | Epic Auto Towers | 557 | 236 | 50k-100k |
| 5460910 | Mayday Airways | 485 | 123 | 20k-50k |
| 2096510 | The Ouroboros King | 398 | 90 | 50k-100k |
| 2494350 | Pro Cycling Manager 2024 | 330 | 130 | 20k-50k |
| 1903970 | World Championship Boxing Manager 2 | 61 | 29 | 0-20k |

SteamSpy has no review counts for Pro Cycling Manager 25 and 26. Their Steam pages show 75% of 500 and 70% of 164.

## Complaints in the top negative reviews

- UNO: forced Ubisoft Connect, crashes, servers down, long loading.
- Draw & Guess: few English lobbies, sexual content in public rooms, free rivals.
- Youtubers Life: abandoned after success, repetitive, time runs too fast.
- Cultist Simulator: repeated card dragging, many timers, hidden rules, no queue or auto-repeat.
- Motorsport Manager: old bugs, no updates, repetitive after a few seasons.
- Planetbase: too little content, colonists ignore needs and priorities.
- Startup Company: shallow, much waiting and clicking, every product plays alike; recent ones add interface bugs.
- This Is the Police 2: long cutscenes, officers refuse work, slow tactical missions.
- SimAirport: passengers, vehicles and workers get stuck; confusing interface; updates stopped for about a year (2021 review).
- Swag and Sorcery: abandoned, slow grind, no automation.
- Big Pharma: no planning mode, deleting refunds half, slow tab switching, tedious rebuilding, long waits; also shallow economy and sameness.
  Newest negative reviews mostly say boring or overpriced.
- Out There: luck decides runs, repetitive.
- Good Company: abandoned, campaign bugs, changing a product means reconfiguring many machines, no multi-select or bench cloning.
  Newest ones repeat abandoned and missing quality-of-life; some say cheap products are pointless.
- Richman 4: crashes, no full screen.
- Breachway: slow fights, luck, heat system, save-corrupting bugs.
- The Shrouded Isle: short, little replay value, hidden traits make it luck.
- Railroad Corporation: no signals, trains deadlock, shallow.
- Sweet Transit: repeated unlocks per town, unclear rules, train crashes, hard to recover from debt.
- Pile Up!: broken tutorial and progression, unclear effects, fiddly stacking.
- Transport INC: premade routes, random demand, slow with many vehicles, cluttered interface.
- Empire TV Tycoon: hourly random audience, rigid, information spread over floors.
- Epic Auto Towers: first boss blocks most builds, luck.
- Mayday Airways: worse than its demo.
- The Ouroboros King: AI runs away, little content, unbalanced pieces and relics.
- Pro Cycling Manager 25 and 26: little change each year, career crashes and blocked saves, season planner cannot be overridden, breakaways fail.
  One reviewer says the series survives only because no alternative is ready.
- World Championship Boxing Manager 2: no rankings, titles or weight classes; shallow.

## Later or rival games (Steam pages)

- The Cyclist: Tactics, 2021, by the studio behind Automation: 96% of 100 reviews; SteamSpy 0-20k owners.
- Velo Victory (cycling manager), one named developer, planned Q2 2027. Cycling Champion, early access 2026-07-16, 84% of 13.
- ProPeloton Manager, free browser game, launched 2026-12-10 (gamedev.net post). Cycling Zone, free browser game.
- Motorsport Manager 2 announced for 2027 (gamingonlinux.com, traxion.gg). Golden Lap: SteamSpy 571 / 85.
- Mad Television Tycoon, early access 2026-04-09: 83% of 293.
- Airport CEO: 82% of 4,714 English reviews.
- Software Inc.: 94% of 5,706 English reviews. Software CEO: not released when read.
- LEATHER: Tactical Boxing Management: not released when read. Press release title: Boxing Tycoon on Steam on December 10.
- Gambonanza (chess roguelike), 2026-05-01: 77% of 891 English reviews.
- Alchemy Factory, 1.0 on 2026-09-07: 90% of 1,669 English reviews; shared blueprints and a shop layer.
- Modulus: Factory Automation, 2026-04-02: 90% of 881. Factory 95, 2026-04-22: 85% of 60. 2D Factory, 2026-09-30: 5 reviews.
- Little Big Workshop: SteamSpy 2,145 / 383. Masterplan Tycoon: SteamSpy 467 / 177.
- Pharma-themed: Pharma Craft (75% of 28), Pharma R&D Manager (3 reviews), Pharma Inc Simulator (not released).

## Market

- howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/ : 20,282 games released on Steam in 2025; 608 reached 1,000 reviews (2.99%).
- steampageanalyzer.com/blog/steam-niches-2026-filling-fastest : releases from January 1 to September 27, 2026 against 2025: Automation 304 to 822,
  Idler 626 to 1,566, Roguelike Deckbuilder 164 to 316. Share of games released January 2024 to June 2025 that reached 1,000 reviews:
  Automation 8.4%, all Steam 4.2%. US store view, so review counts may be English only.
- gamedeveloper.com, "An analysis of Big Pharma's sales results": one-man studio; about 5x return on development and marketing cost
  before the publisher cut; trade shows, press, YouTubers and large paid Facebook and Twitter ads.
- gamedeveloper.com, "Deep dive: how Shapez.io went from web game to $1 million Steam hit": free web version first, 958 wishlists at launch,
  54,000 Steam purchases at the time; streamers, Reddit and a Chinese partner drove traffic.
- en.wikipedia.org/wiki/Pro_Cycling_Manager : made in cooperation with most major professional teams.
