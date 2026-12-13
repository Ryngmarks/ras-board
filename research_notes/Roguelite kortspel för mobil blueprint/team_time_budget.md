# Team, time and budget for a roguelite deckbuilder (mobile, possibly PC)

> **Research status — read first.** Notes compiled 13 December 2026. Two tooling limits shaped these notes:
> 1. **Page fetching was blocked** for every host tried (en.wikipedia.org, localthunk.com, gamedevreports.substack.com, www.pocketgamer.biz, www.gamesradar.com). Every cited finding below therefore rests on **search-result extracts** (title + quoted snippet), not on a full read of the page. Where an extract did not say which of several result pages a number came from, this is flagged.
> 2. **The shared web-search budget ran out** after five search batches (33 queries); a sixth batch of eight queries was refused. The planned batches on Swedish/Nordic funding, platform deals, revenue distributions, AI productivity, post-launch costs and Swedish practicalities **did not run**. Those questions are answered only partly; what is missing is listed under each "Gaps" heading.
>
> Items marked **"Unverified lead"** in the Gaps sections are the researcher's own recollection (training knowledge up to mid-2026). They were **not checked in this session and have no URL**. They are there to tell a follow-up researcher what to look for, and should not be printed as facts without verification.

---

## 1. Development histories with numbers (comparable games)

### Takeaway
Most successful comparables for which data was found were made by **1–4 core people (up to about six with collaborators) over roughly 1.5–4 years**, usually starting from a game-jam or paper prototype, and none has a public budget. The large-team examples (Hearthstone at 15 people, Marvel Snap with USD 30M before launch, Legends of Runeterra losing money) belong to a different cost class and are useful only as contrast.

### Cited Findings

**Summary table (all figures from the sources cited in the bullets below; "n/f" = not found)**

| Game | Core team | Start → first public release | → 1.0 / status | Funding / publisher | Budget |
|---|---|---|---|---|---|
| Slay the Spire | 2 founders | ~2.5 years to Early Access (Nov 2017) | 1.0 Jan 2019 | n/f in session (see Gaps) | n/f |
| Slay the Spire 2 | Formerly 2, "has since hired more" + collaborators | 2 years of work scrapped in 2023 for an engine switch; EA 5 Mar 2026 | EA planned for 1–2 years | n/f | n/f |
| Balatro | 1 (solo, hobby at first) | Dec 2021 → 20 Feb 2024 (~26 months) | Launched as 1.0 | Publisher Playstack from mid-2023 | n/f |
| Monster Train | Studio team, size n/f | Company game jam Sept 2018 → 2020 | — | Publisher Good Shepherd | n/f |
| Monster Train 2 | Studio of 19 (late 2025, whole studio) | Released 21 May 2025 | — | n/f | n/f |
| Wildfrost | 2 | Mar 2020 → 12 Apr 2023 (~37 months) | Launched as 1.0 | Publisher Chucklefish | n/f |
| Cobalt Core | 2 | 1 Nov 2021 → 8 Nov 2023 (~24 months) | Launched as 1.0 | Publisher Brace Yourself Games | n/f |
| Dawncaster | 2 (15 names in credits) | Mobile 11 Mar 2021 | Steam 6 Feb 2026 | Self-published | n/f |
| Vault of the Void | 1 | Hobby; EA 20 Nov 2020 | 1.0 4 Oct 2022 | n/f | n/f |
| Slice & Dice | 1 + a collaborator | v1.0 mid-2021 | 2.0 Oct 2022, 3.0 Mar 2024 | Released under the developer's own name | n/f |
| Peglin | 4 to EA, 6 by 2023 | EA 25 Apr 2022 | 1.0 27 Aug 2024 | n/f | n/f |
| Backpack Hero | ~3 | Demo 31 Jan 2022; EA 15 Aug 2022 | 1.0 15 Nov 2023 | Kickstarter USD 223k | Goal USD 20k |
| Dicey Dungeons | 1 → ~6 | 7-day jam, Mar 2018 → 2019 | — | n/f | n/f |
| Inscryption | 1 primary + composer | 48-hour jam, late 2018 | — | Publisher Devolver | n/f |
| Hearthstone | 15 until late closed beta | ~2008 → Mar 2014 | — | Blizzard | n/f |
| Marvel Snap | 5 at funding | Jan 2019 funding → 2022 | — | USD 30M NetEase, later USD 100M | — |

**Slay the Spire (Mega Crit)**
- Developed by Seattle-based indie studio Mega Crit, with Anthony Giovannetti and Casey Yano as lead developers. — [Wikipedia: Slay the Spire](https://en.wikipedia.org/wiki/Slay_the_Spire)
- Mega Crit "worked on the game for two and a half years before launching it into Early Access in November [2017]"; it left Early Access in January 2019, reportedly at over a million sales, which the article credits largely to streamers. — [Edge, 20 June 2019 (via PressReader)](https://www.pressreader.com/australia/edge/20190620/282351156287993)
- Early Access sales reached 700,000, with the breakout credited to China (article title). — [GamesBeat](https://gamesbeat.com/slay-the-spire-has-china-to-thank-for-launching-its-700000-sales-in-steam-early-access/)
- The team took "a metric-driven focus early in development" and kept using data throughout Early Access, across "over a year of constant updates and changes"; the game sold over 1 million copies in its first year after its Early Access launch. — [Game Developer, GDC 2019 talk preview](https://www.gamedeveloper.com/design/learn-i-slay-the-spire-i-s-metrics-driven-approach-to-game-balancing-at-gdc-2019); [GDC Vault](https://www.gdcvault.com/play/1025731/-Slay-the-Spire-Metrics)
- Balance method (secondary summary of the talk): Giovannetti watched streamers and their chat rather than running conventional playtests; cards nobody picked were flagged as underpowered, cards over-represented in winning decks as overpowered. — [teemo.dev summary](https://teemo.dev/game-design/slay-the-spire/systems/telemetry-analytics-and-balance-method/)
- Built in LibGDX; apart from "some early physical prototyping" it was always intended as a digital game. Giovannetti led design and also programmed. — [Game Developer, Road to the IGF](https://www.gamedeveloper.com/disciplines/road-to-the-igf-mega-crit-games-i-slay-the-spire-i-)
- Casey Yano quit his job to work on the game (PC Gamer roundtable coverage; the extract did not say which of PC Gamer's roundtable articles carried the remark). — [PC Gamer](https://www.pcgamer.com/games/card-games/we-ended-up-flipping-a-coin-slay-the-spire-devs-left-it-up-to-pure-chance-whether-theyd-make-a-sequel-or-something-else)

**Slay the Spire 2 (Mega Crit)**
- Mega Crit "was formerly a two-person studio, and has since hired more individuals and works with various collaborators" on the sequel. No headcount was found. — [Mega Crit: About](https://megacrit.com/about)
- In 2023 the studio announced it would essentially scrap two years of work and port the game to a new engine; the game is built on Godot. — [Kotaku](https://kotaku.com/slay-the-spire-2-unity-godot-balance-changes-review-bomb-mega-crit-2000687181); [Wikipedia: Slay the Spire II](https://en.wikipedia.org/wiki/Slay_the_Spire_II)
- Early Access was first expected in 2025 and was pushed in September 2025 to March 2026 "to make sure we're upholding the quality bar". — [AV Club](https://www.avclub.com/slay-the-spire-2-early-access-delayed)
- Entered Early Access on 5 March 2026; peaked at 430,456 concurrent Steam players and sold 5 million copies within one month (figure appeared in the search extract without a page attribution; the pages returned were the two cited here). — [Wikipedia: Slay the Spire II](https://en.wikipedia.org/wiki/Slay_the_Spire_II); [PCGamesN, April 2026](https://www.pcgamesn.com/slay-the-spire-2/roadmap-neowsletter-april-2026)
- Planned to stay in Early Access one to two years; in April 2026 Casey Yano said the studio will not massively expand to finish faster and published a roadmap without dates ("Exacting deadlines produce sloppy, uninspired work"). Most work since launch had been bug fixing, reworks, balancing and visual polish. — [PC Gamer](https://www.pcgamer.com/games/card-games/i-dont-want-sloppy-spire-2-slay-the-spire-2-dev-teases-exciting-updates-rejects-the-concept-of-deadlines/); [Mega Crit Neowsletter, 17 April 2026](https://megacrit.com/news/2026-4-17-neowsletter-issue-21/)
- Hundreds of card ideas were cut; 100–200 cards were considered per character before paring down to around 60 each. — [PC Gamer](https://www.pcgamer.com/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process)
- The studio originally wanted to keep updating the first game; the publisher handling the first game's ports shut down, which fed into the decision to make a sequel. — [PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-devs-werent-going-to-make-a-sequel-but-then-the-publisher-handling-the-first-games-ports-shut-down-and-things-got-very-murky/)

**Balatro (LocalThunk, publisher Playstack)**
- Development began in December 2021 as a hobby project while LocalThunk worked in IT; he took a break of a few months in 2022. — [PC Gamer on the official timeline](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception); [Nintendo Life, March 2025](https://nintendolife.com/news/2025/03/i-felt-totally-overwhelmed-balatro-dev-releases-development-timeline)
- Playstack made contact around May–June 2023, just before LocalThunk had planned to launch the game himself; he then hired a lawyer, set up a business and signed. The partnership was announced on 21 September 2023. — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception); [Games Press release](https://gamespress.com/Playstack-Goes-All-In-on-Developer-LocalThunks-Balatro-in-Latest-Publi)
- Playstack found the game because a staff member checked every new Steam page daily and saw it the day it went up. — [PC Gamer](https://pcgamer.com/games/card-games/balatro-publisher-playstack-only-discovered-it-because-they-had-a-guy-checking-all-the-new-releases-on-steam-every-day-i-saw-the-game-the-day-it-went-up-on-steam)
- Before the publisher deal the Steam beta had very little traction: "a paltry 48 wishlists" at the end of one early month (the extract did not name the month). — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception)
- LocalThunk is a solo developer in Canada and Balatro was his first commercial title; he had made hobby games before and originally considered a Steam release partly as a portfolio piece to get a developer job. — [Games Press release](https://gamespress.com/Playstack-Goes-All-In-on-Developer-LocalThunks-Balatro-in-Latest-Publi); [GamesRadar](https://www.gamesradar.com/games/roguelike/balatro-creator-initially-considered-a-steam-release-in-part-to-help-get-a-game-developer-job-somewhere-and-after-5-million-sales-id-say-he-found-one)
- What the publisher provided: LocalThunk credited Playstack with multi-language support and day-one console ports, which widened the game's reach. Playstack's communications director was the public voice of the game. No source found itemising Playstack's QA work. — [Wikipedia: Balatro](https://en.wikipedia.org/wiki/Balatro_(video_game)). A Pocket Gamer.biz feature on Playstack's role exists but could not be opened: [Pocket Gamer.biz](https://www.pocketgamer.biz/how-playstack-bet-on-balatro-and-won-big)
- Launched 20 February 2024; LocalThunk was amazed at selling 50,000 copies, and the game went on to sell 5 million. — [Windows Central](https://www.windowscentral.com/gaming/the-numbers-on-that-page-made-no-sense-balatro-developer-recalls-his-amazement-at-selling-50-000-copies-of-his-game-which-went-on-to-sell-5-million)
- Health cost: LocalThunk described being in "super crunch mode" and wrote about physical and mental health problems caused by the stress of development. — [GamesRadar](https://gamesradar.com/games/roguelike/i-was-in-super-crunch-mode-balatro-creator-opens-up-on-the-toll-the-stress-of-indie-development-took-on-his-physical-and-mental-health)
- Scope anecdote: the game was planned with 120 jokers; someone at the publisher mentioned 150 and he made 30 more rather than correct them. — [PC Gamer](https://www.pcgamer.com/games/card-games/balatro-was-only-supposed-to-have-120-jokers-but-instead-of-correcting-a-publisher-mistake-localthunk-just-made-30-more-of-them/)

**Monster Train and Monster Train 2 (Shiny Shoe)**
- The idea came from a company-wide game jam at Shiny Shoe in September 2018; the first prototype was very different (set in a castle, real time). — [Digitally Downloaded Q&A with Mark Cooke, Feb 2020](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html)
- Released in 2020, published by Good Shepherd Entertainment; described by PC Gamer as a "smash success". — [Wikipedia: Monster Train](https://en.wikipedia.org/wiki/Monster_Train); [PC Gamer "Stacked Deck" (via Magzter)](https://magzter.com/stories/technology/PC-Gamer-US-Edition/STACKED-DECK)
- In 2020 about half the team were industry veterans and the studio had mostly done support work for other teams' titles before this release. Balance used internal playtesting, private and public beta testers, and data collection together. — [Film Stories preview](https://filmstories.co.uk/gaming/monster-train-literally-a-train-full-of-monsters/)
- Mobile version: premium at USD 9.99 at launch, USD 7.99 from December 2022, USD 5.99 in June 2023. — [TouchArcade, June 2023](https://toucharcade.com/2023/06/05/monster-train-mobile-price-discount-ipad-iphone-strategy-roguelike-deck-builder-card/)
- Monster Train 2 released 21 May 2025; in a late-2025 interview Mark Cooke described Shiny Shoe as a 19-person studio (whole studio, not the Monster Train 2 team). — [Gamepressure interview](https://www.gamepressure.com/newsroom/shiny-shoe-ceo-mark-cooke-explains-why-monster-train-needed-a-seq/zd8975)
- Monster Train 2 reached half a million copies and published a roadmap of updates and DLC (article title). — [PCGamesN](https://www.pcgamesn.com/monster-train-2/roadmap-updates-dlc)

**Wildfrost (Deadpan Games + Gaziter, publisher Chucklefish)**
- Two-person core team: Will Lewis (programmer/designer) and Gaziter (artist/designer), working remotely from different continents. — [MCV/Develop, "When We Made… Wildfrost"](https://mcvuk.com/business-news/when-we-made-wildfrost/); [Wildfrost press kit](https://www.wildfrostgame.com/presskit/)
- Started March 2020 from Gaziter's paper card game; by September 2020 the prototype had grown enough to begin full development; a physical card version came first to test mechanics. — [MCV/Develop](https://mcvuk.com/business-news/when-we-made-wildfrost/)
- Playable in Steam Next Fest, October 2022; released on PC and Switch on 12 April 2023. — [Press release](https://thegg.net/press-releases/the-beautiful-deck-building-roguelike-wildfrost-will-be-playable-during-steam-next-fest-october-2022/); [MCV/Develop](https://mcvuk.com/business-news/when-we-made-wildfrost/)

**Cobalt Core (Rocket Rat Games, publisher Brace Yourself Games)**
- Made by two people, co-founders John Guerra and Ben Driscoll; it was the studio's second game. — [Game Developer, March 2024](https://gamedeveloper.com/design/how-cobalt-core-makes-movement-as-exciting-as-fighting-in-its-roguelike-deckbuilder-combat); [Wikipedia: Cobalt Core](https://en.wikipedia.org/wiki/Cobalt_Core)
- Early work dated to 1 November 2021; released 8 November 2023. A paper prototype and Tabletop Simulator were used for early testing. — [Turn Based Lovers interview](https://turnbasedlovers.com/10-turns-interview/with-cobalt-core-devs/); [Wikipedia: Cobalt Core](https://en.wikipedia.org/wiki/Cobalt_Core); [making-of feature (TechTribune reprint)](https://fr.techtribune.net/d2/jeux-videos/the-making-of-cobalt-core-how-tabletop-simulator-and-inscryption-were-the-secret-catalysts-behind-this-clever-deckbuilding-roguelike/863512/)
- The team approached "a few publishers, not that many" and the time from first contact to signing with Brace Yourself was "pretty fast". — [Turn Based Lovers interview](https://turnbasedlovers.com/10-turns-interview/with-cobalt-core-devs/)

**Dawncaster (Wanderlost Interactive, Netherlands) — the closest mobile-first comparable**
- Described as a two-person indie studio's first game; MobyGames lists 15 credits including Rick van der Wal and David Janssen, so contractors and contributors exceed the core two. — [TV Tropes](https://tvtropes.org/pmwiki/context.php?groupname=VideoGame&title=Dawncaster); [MobyGames](https://www.mobygames.com/game/200946/dawncaster/)
- Mobile launch 11 March 2021; Steam launch 6 February 2026, at which point it had more than 250,000 mobile downloads. — [TV Tropes](https://tvtropes.org/pmwiki/context.php?groupname=VideoGame&title=Dawncaster); [Games Press](https://www.gamespress.com/Dawncaster-asks-What-if-your-favorite-RPG-is-a-card-game)
- Publisher of record on Google Play is Wanderlost Interactive B.V. (a Dutch limited company). — [Google Play listing](https://play.google.com/store/apps/details?id=games.WanderlostInteractive.Dawncaster&hl=en_IN)

**Solo-made comparables**
- Vault of the Void: made by Josh Bruce (Spider Nest Games, Brisbane), a concept artist who started it as a hobby project "with no prior programming knowledge"; the press kit calls it the by-product of "4+ years of learning". Early Access 20 November 2020, 1.0 on 4 October 2022; later reported at over 100,000 copies and heading to mobile. — [Games Press](https://gamespress.com/Cleanse-The-Corruption-in-Roguelike-Deckbuilder-Vault-of-the-Void-Rele); [GameSpace](https://www.gamespace.com/all-articles/news/vault-of-the-void-exits-early-access-with-v1-0/); [Pocket Gamer](https://www.pocketgamer.com/vault-of-the-void/coming-soon)
- Slice & Dice: developer tann has published Android games since 2015; the game has over 1 million Google Play installs. Devlog shows v1.0.2 in July 2021, 2.0 in October 2022 and 3.0 on iOS/Steam/Android in March 2024. One devlog says "a3um and I are still working on it", so it is not strictly solo (the extract did not state the collaborator's role). — [AppBrain](https://www.appbrain.com/dev/Tann/); [itch.io devlog](https://tann.itch.io/slice-dice/devlog); [itch.io devlog post](https://tann.itch.io/slice-dice/devlog/552747/still-working)
- Luck Be a Landlord: made by Dan DiIorio, sole founder and lead developer of TrampolineTales; console versions followed on 6 February 2025. A press release gives 6 June 2023 for PC, while Automaton was already reporting the game's unexpectedly strong sales on 24 January 2023 — the dates conflict and were not resolved. — [TrampolineTales press kit](https://www.trampolinetales.com/lbal/presskit); [Game Developer press release](https://www.gamedeveloper.com/press-release/roguelike-deckbuilder-luck-be-a-landlord-crushes-capitalism-on-consoles-feb-6-2025); [Automaton, Jan 2023](https://automaton-media.com/articles/newsjp/20230124-234769/)

**Small teams (3–6)**
- Peglin (Red Nexus Games): four people got the game to Early Access (art by the lead's girlfriend, development by him and a friend); six people worked at the studio by September 2023. PC Early Access 25 April 2022, mobile Early Access 25 April 2023, 1.0 on 27 August 2024 "after two and a half years of Early Access". Sold over 400,000 copies in its first Early Access year. — [TouchArcade interview, Sept 2023](https://toucharcade.com/2023/09/11/pegilin-future-content-dlc-pricing-features-cross-save-steam-early-access-community-console-ports-interview/); [Shacknews](https://shacknews.com/article/127914/peglin-developer-talks-making-the-game-with-a-four-person-team); [Wikipedia: Peglin](https://en.wikipedia.org/wiki/Peglin)
- Backpack Hero (Jaspel, Baltimore): itch.io demo 31 January 2022; Kickstarter asked USD 20,000, passed it in under 24 hours and closed 6 May 2022 at over USD 223,000 from more than 9,000 backers; Early Access 15 August 2022; 1.0 on 15 November 2023. The itch.io page lists three authors. — [Press release](https://www.24-7pressrelease.com/press-release/491107/indie-game-backpack-hero-smashes-kickstarter-goal); [itch.io devlog](https://thejaspel.itch.io/backpack-hero/devlog/366739/kickstarter-is-now-live); [Wikipedia: Backpack Hero](https://www.wikipedia.org/wiki/Backpack_Hero)
- Dicey Dungeons: started by Terry Cavanagh as a 2018 Seven Day Roguelike jam entry inspired by Dream Quest; a free in-progress version was online from March 2018; he then assembled a team of an artist, musician, writer, second programmer and a PR person within a month or two. PC release 2019, Switch 15 December 2020. — [Game Developer, Road to the IGF](https://www.gamedeveloper.com/disciplines/road-to-the-igf-cavanagh-houston-dobbe-s-i-dicey-dungeons-i-); [Nintendo Life](https://www.nintendolife.com/news/2021/01/feature_dicey_dungeons_terry_cavanagh_and_chipzel_on_inspirations_characters_and_the_crystal_maze); [Wikipedia: Dicey Dungeons](https://en.wikipedia.org/wiki/Dicey_Dungeons)
- Inscryption: began as "Sacrifices Must Be Made", built by Daniel Mullins in 48 hours for Ludum Dare 43 (late 2018); positive response on itch.io led him to expand it. Mullins was the primary creator, Jonah Senzel the composer, Devolver the publisher. — [Game Developer](https://www.gamedeveloper.com/design/how-game-jam-sacrifices-became-inscryption); [Wikipedia: Inscryption](https://en.wikipedia.org/wiki/Inscryption)
- Pirates Outlaws: Fabled Game Studio is based in **Shenzhen** (not Hong Kong), founded March 2018 by French producer Nicolas Lavergne; the studio claims well over 3 million downloads; Pirates Outlaws 2: Heritage entered Steam Early Access on 4 December 2025. — [Gematsu](https://www.gematsu.com/companies/fabled-game-studio); [Games Press](https://www.gamespress.com/Pirates-Outlaws-2-Heritage-Drops-Anchor-on-Steam-Early-Access-Today)
- Night of the Full Moon: published by Giant Network; about 10,969 Steam reviews across all languages. — [Steam store page](https://store.steampowered.com/app/769560/_Night_of_Full_Moon/)

**Large-team contrast**
- Hearthstone: until near the end of the closed beta the team had only 15 members, the smallest at Blizzard. Team 5 formed around 2008 and for a long time was a very small group focused on prototyping; a Flash prototype existed after about a year; the game was announced March 2013, entered beta August 2013 and fully released March 2014. Two designers iterated with the prototype and physical replicas while the rest were reassigned for about a year. — [Hearthstone Wiki: Team 5](https://hearthstone.wiki.gg/wiki/Team_5); [Hearthstone Wiki: Design and development](https://hearthstone.wiki.gg/wiki/Design_and_development_of_Hearthstone)
- Marvel Snap: Second Dinner was a five-person team when it took a USD 30 million minority investment from NetEase (January 2019) and expected to grow to 10–15 people. In January 2024 it raised a USD 100 million Series B led by Griffin Gaming Partners; by then the game had generated over USD 200 million and 22 million downloads. — [Game Developer](https://gamedeveloper.com/game-platforms/second-dinner-grabs-marvel-partnership-and-30m-investment-for-inaugural-game); [Automaton](https://automaton-media.com/articles/newsjp/20190104-82629/); [GamesBeat](https://gamesbeat.com/marvel-snap-dev-second-dinner-raises-100m-investment/)
- Legends of Runeterra: in January 2024 Riot cut about 530 jobs (roughly 11% of staff), shrank the Runeterra team and refocused it on the single-player Path of Champions mode, stating the game cost "significantly more to develop and support than it generates". — [Riot Games, 2024 Rioter update](https://www.riotgames.com/en/news/2024-rioter-update); [Dot Esports](https://dotesports.com/lor/news/legends-of-runeterra-to-be-drastically-scaled-back-due-to-financial-shortcomings)

### Inferences
- **Typical calendar time for 1–2 people is 2–3 years to a 1.0, and longer when Early Access is used.** Balatro ~26 months (Dec 2021 → Feb 2024), Cobalt Core ~24 months, Wildfrost ~37 months, Slay the Spire ~2.5 years to Early Access plus ~14 months to 1.0 (about 3 years 8 months in total).
- **Slay the Spire 2 took roughly five years to reach Early Access**, if the "two years of work" scrapped in 2023 is counted (start about 2021, Early Access March 2026). Even a well-funded, experienced team paid a two-year penalty for an engine change.
- **Early Access periods in this genre run about two years**: Vault of the Void ~22.5 months (the GameSpace article says "a little over two years", which does not match the 20 Nov 2020 and 4 Oct 2022 dates), Peglin ~28 months, Backpack Hero ~15 months, Slay the Spire ~14 months.
- **Publisher timing in the Balatro case:** first contact came about 18 months into development, the announcement about 21 months in, and launch about 8 months after first contact. The publisher arrived when the game was nearly finished and added localisation and console ports rather than funding the build.
- **Mobile-first can be the long game.** Dawncaster shipped on mobile in 2021 and only reached Steam almost five years later, which implies years of continuous post-launch development by a two-person core.
- The request brief's assumption that Pirates Outlaws comes from a Hong Kong team is not supported; sources place the studio in Shenzhen.

### Gaps
- **No public development budget was found for any game on the list.** Monster Train's budget, Shiny Shoe's team size on the first game and Monster Train 2's development length were not found.
- Slay the Spire: start year, how the founders funded it, number of playtesters, the Netrunner-community link and the number of Early Access weeks/patches were **not confirmed** in this session.
  - *Unverified lead:* development began around mid-2015, self-funded from savings; Early Access 14 Nov 2017 → 1.0 on 23 Jan 2019 with roughly weekly patches; sales in the first weeks were only around 2,000 copies before a Chinese streamer picked it up; console ports were published by Humble Bundle (2019), iOS followed in June 2020 and Android in February 2021; Giovannetti's Netrunner community supplied early playtesters.
- Slay the Spire 2: current headcount and the exact start date not found.
- Balatro: whether and when the mobile version shipped was not confirmed (the Wikipedia extract only said ports were planned). *Unverified lead:* iOS/Android released 26 September 2024; about 1 million copies in the first month.
- Marvel Snap: the extract said "launched in June 2022"; *unverified lead:* global launch was 18 October 2022. Treat the month as unconfirmed.
- Exact release dates not present in the extracts: Monster Train (*unverified lead:* 21 May 2020), Inscryption (*unverified lead:* 19 October 2021), Dicey Dungeons (*unverified lead:* 13 August 2019).
- Night of the Full Moon and Pirates Outlaws: team sizes not found. Dawncaster: no developer interview found; the "two-person" figure comes from a fan wiki.
- Luck Be a Landlord: development length and revenue not found; PC release date conflict unresolved.

---

## 2. Typical indie budget ranges and cost items (2024–2026)

### Takeaway
Labour is the budget: sources say most of an indie game's cost is wages or the developer's own living costs over time, and the only solid aggregate found puts the **median publisher advance at USD 300,000** (average USD 675,000). Priced line items were found only for localisation (about USD 0.10–0.18 per word per language) and outsourced QA (about USD 15–50 per tester-hour); art, music, porting, trailer and PR price ranges were not retrieved.

### Cited Findings

**Overall size**
- "The vast majority of costs come from wages – labor over time"; developers quoted say most players have no idea what games cost and that hits like Balatro are the exception. — [GamesRadar](https://www.gamesradar.com/games/most-players-have-no-idea-how-much-games-cost-to-make-and-everythings-more-expensive-than-people-think-devs-say-as-indie-hits-like-balatro-are-the-exception)
- Eastshade postmortem: most of the budget was the developers' living costs. — [Game Developer](https://www.gamedeveloper.com/business/postmortem-eastshade)
- One 2026 guide (which says it draws on developer surveys, GDC postmortems and public budget disclosures) estimates that the median indie game on Steam costs USD 30,000–60,000 to make when opportunity cost is included, against roughly USD 5,000–15,000 lifetime gross revenue. Low-reliability source: commercial blog, methodology not shown. — [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-game-development-costs)
- Publisher advances as a proxy for funded budgets: in Voyer Law's analysis of 100+ developer–publisher agreements signed 2017–2025, the **average advance was USD 674,861, the median USD 300,000**, range USD 20,000 to over USD 6 million. — [GameDev Reports summary](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in); [games.gg](https://games.gg/news/publishing-agreements-in-2025-voyer-law-analysis/)
- Micro-budget solo example: TrampolineTales (the Luck Be a Landlord developer) publishes budget breakdowns for his small games; "What's the Password?" sold about 1,000 Steam copies and 200 mobile copies for about USD 4,500 to the developer after taxes, discounts, regional pricing and store cuts, and the post title says that made it profitable. — [TrampolineTales blog](https://blog.trampolinetales.com/whats-the-password-is-now-profitable-budget-breakdown/); [second breakdown, Maze Mice](https://blog.trampolinetales.com/maze-mice-is-now-profitable-budget-breakdown/)
- Crowdfunded example: Backpack Hero set a USD 20,000 goal and raised over USD 223,000 (2022). — [Press release](https://www.24-7pressrelease.com/press-release/491107/indie-game-backpack-hero-smashes-kickstarter-goal)
- Upper contrast: Clair Obscur: Expedition 33 cost less than USD 10 million. — [GamesRadar](https://www.gamesradar.com/games/rpg/for-the-price-of-one-marvels-spider-man-2-you-could-make-roughly-30-clair-obscur-expedition-33s-as-developer-reveals-2025s-indie-darling-cost-less-than-usd10-million-to-make)

**Localisation**
- Benchmark: about USD 0.14 per source word for professional game text, range USD 0.10–0.18 (cited as Nimdzi/ProZ game translation benchmarks). — [Voxbooster, 2026](https://voxbooster.com/blog/game-localization-statistics-2026)
- Vendor price list (Allcorrect): English → Simplified Chinese USD 0.11–0.13 per word; English → Traditional Chinese or Japanese USD 0.13–0.15; European languages such as French and German about EUR 0.10–0.14. — [Allcorrect pricing](https://allcorrectgames.com/localization-pricing/)
- Another vendor puts industry rates at roughly USD 0.10–0.20 per word; an older general-purpose table lists Japanese at USD 0.25 and Mandarin at USD 0.23 against USD 0.07–0.08 for French/Italian/German/Spanish. — [Pangea](https://www.pangea.global/blog/game-localization-cost-budget-planning-and-roi-for-studios/); [Centus](https://centus.com/blog/localization-costs)
- Trend: the game text localisation market was an estimated USD 246 million in 2025, and "AI-driven price erosion is reducing cost per word faster than content volume can grow". — [Allcorrect](https://allcorrectgames.com/insights/game-text-localization-market-2025-revenue-estimates-and-key-trends/)
- Language priority: Simplified Chinese passed English as the most-used Steam language (33.7% vs 33.5%, Valve 2024 data); the guide recommends Simplified Chinese, Japanese and Korean first. — [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/steam-localization-languages)
- In practice a publisher often carries this cost: Playstack supplied Balatro's multi-language support. — [Wikipedia: Balatro](https://en.wikipedia.org/wiki/Balatro_(video_game))

**QA (all figures from vendor blogs, 2026; treat as rough)**
- Outsourced manual QA about USD 15–50 per tester-hour; another guide gives USD 12–35 offshore and USD 35–75 for US-based or specialised testers. Other billing models: USD 1,000–15,000 per test cycle, or USD 2,500–8,000 per tester per month. — [GameDevOutsourcing](https://www.gamedevoutsourcing.com/blog/game-qa-outsourcing-cost); [GameTactics](https://www.gametactics.io/blog/game-qa-testing-outsourcing-guide); [SnoopGame](https://snoopgame.com/blog/how-much-does-game-qa-testing-cost/)
- A pre-launch compliance pass for the App Store, Google Play and Steam "usually adds USD 1,500 to 5,000"; rule of thumb for an indie QA budget is 5–15% of the total. — [GameDevOutsourcing](https://www.gamedevoutsourcing.com/blog/game-qa-outsourcing-cost)
- A low-end managed provider lists a junior game QA engineer at USD 10 per hour part-time. — [Testers Hub](https://testers-hub.com/hire-game-testers-indie-game)

**Art and music (weak, old or generic data only)**
- A commercial guide estimates a single 2D sprite at USD 20–30. — [iLogos](https://ilogos.biz/how-much-does-it-cost-to-make-an-indie-game/)
- Telepath Tactics postmortem (2015): music budget USD 4,500; the developer could not pay himself from the budget. — [Game Developer](https://www.gamedeveloper.com/business/telepath-tactics-brass-tacks-and-sales-stats)

### Inferences
- **Localisation arithmetic** (word counts are the researcher's assumption — no source for card-game word counts was found): cost ≈ words × rate × languages.
  - Low: 10,000 words × USD 0.10 × 5 languages = USD 5,000.
  - Mid: 20,000 words × USD 0.14 × 8 languages = USD 22,400.
  - High: 30,000 words × USD 0.18 × 10 languages = USD 54,000.
  - Card text is repetitive keyword text, so translation-memory discounts should push real quotes toward the low end; every post-launch card update adds a re-translation cost in each language.
- **QA arithmetic:** 200 outsourced tester-hours at USD 15–50 is USD 3,000–10,000; adding one store-compliance pass gives roughly USD 4,500–15,000 for a small release.
- **What the median advance buys:** USD 300,000 spread over a 3-person team for 24 months (72 person-months) is about USD 4,200 per person-month; the USD 675,000 average gives about USD 9,400. The median deal therefore funds a small team at below-market pay, consistent with the "labour is the budget" statements.
- The 2–4 person comparables in section 1 (Wildfrost, Cobalt Core, Peglin) fit inside the Voyer median-to-average band if the developers were paid modestly; none of them has confirmed this.

### Gaps
- **Not retrieved (search budget exhausted):** price ranges for card illustration and UI art, music and SFX, console/mobile porting, trailer production, PR/marketing agency retainers, event costs, software licences, legal/company setup, and device-lab costs. No 2024–2026 line-item postmortem for a comparable card game was found.
- Publisher-specific statements about deal sizes (Raw Fury, Devolver, Playstack, Hooded Horse, Kepler) and indie funds (Kowloon Nights, Outersloth, Astra Fund) were not retrieved.
- Typical word counts for card games were not found.
- A page titled "Famous indie game development budgets" appeared in results but was not opened: [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/famous-indie-game-development-budgets). Thimbleweed Park's published Kickstarter budget (USD 600,000+) is another candidate: [MCV](https://mcvuk.com/?p=67384).
- *Unverified leads (store and tool costs, believed stable but not checked this session):* Steam Direct fee USD 100 per game; Apple Developer Program USD 99 per year; Google Play one-time USD 25; standard store cut 30%, with 15% tiers for small developers on Apple (under USD 1M per year) and Google Play (first USD 1M per year); Godot is free, Unity Personal is free below a revenue threshold, GameMaker has a low one-time commercial licence.

---

## 3. Funding options for a Swedish/Nordic small developer in 2026

### Takeaway
The only funding sources confirmed in this session are publisher deals (median advance USD 300,000, median 50/50 revenue share after recoup, developer keeps IP in 96% of deals) and the EU's Creative Europe MEDIA games grant (2026 call: EUR 10M total, up to EUR 200,000 per project, closed 11 February 2026). Swedish regional support, Nordic programmes, platform deals, crowdfunding statistics and the investor scene could not be researched.

### Cited Findings

**Publisher terms (Voyer Law, 100+ agreements signed 2017–2025)**
- Revenue share where there is an advance: developer average 58.2%, median 50%, range 2.5%–90%. Without an advance: developer average 67.9%, median 70%. — [GameDev Reports summary](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in); [games.gg](https://games.gg/news/publishing-agreements-in-2025-voyer-law-analysis/)
- 93.9% of advance deals recoup the advance from revenue; only 48.4% require full recoupment before the developer's first revenue-share payment. Secondary summaries mix these two figures, so check the primary report before quoting. — [games.gg guide](https://games.gg/news/indie-game-publisher-pitching-deals-self-publishing/)
- Advance deals average 6.84 years in length; 49.2% of all agreements auto-renew; audit rights appear in 83.3% of advance deals; developers kept the IP in 96.4% of advance deals. — [games.gg](https://games.gg/news/publishing-agreements-in-2025-voyer-law-analysis/)
- The report's authors caution that it may not fully reflect current conditions. An earlier GDC sample of 30 non-mobile indie deals showed 55% to the developer with an advance and 71% without. — [GameDev Reports summary](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in); [Game Growth Advisor](https://gamegrowthadvisor.com/blog/2026-08-29-find-game-publisher-indie-studio-guide/)

**Grants**
- Creative Europe MEDIA "Video games and immersive content development", call CREA-MEDIA-2026-DEVVGIM: total budget EUR 10 million, lump-sum grant of EUR 200,000 per project, deadline 11 February 2026 17:00 Brussels time. — [Welcomeurope](https://www.welcomeurope.com/en/the-list-of-our-calls-projects/creative-europe-video-games-and-immersive-content-development-2026/); [GamesMarket](https://www.gamesmarket.global/eu-funding-creative-europe-media-games-funding-round-open-until-february-1365435b3cb4698d66a5b7f36dcf95bf/)
- Funding rate: one source says 60% of eligible costs, a Creative Europe Desk document says a maximum of 70% (possibly a different year) — conflict unresolved. — [Welcomeurope](https://www.welcomeurope.com/en/the-list-of-our-calls-projects/creative-europe-video-games-and-immersive-content-development-2026/); [Creative Europe Desk Germany](https://creative-europe-desk.de/files/downloads/get_funded_druckdate_final_ds_0.pdf)
- A 2027 call identifier (CREA-MEDIA-2027-DEVVGIM) is listed on a Cyprus funding portal, suggesting another round; no amounts or dates confirmed. — [Cyprus funding portal](https://www.fundingprogrammesportal.gov.cy/en/call/european-video-games-and-immersive-content-en-2026/)

**Crowdfunding (single case)**
- Backpack Hero: USD 20,000 goal, over USD 223,000 from 9,000+ backers in spring 2022, after a free itch.io demo had built an audience three months earlier. — [Press release](https://www.24-7pressrelease.com/press-release/491107/indie-game-backpack-hero-smashes-kickstarter-goal)

**Strategic investment (contrast)**
- Second Dinner: USD 30 million minority investment from NetEase for a five-person team of ex-Hearthstone leads (2019). — [Game Developer](https://gamedeveloper.com/game-platforms/second-dinner-grabs-marvel-partnership-and-30m-investment-for-inaugural-game)

**Self-funding is the common route**
- Pocket Gamer.biz headline on the 2026 GDC survey: "Self-funding rises among game workers as layoffs persist". — [Pocket Gamer.biz](https://www.pocketgamer.biz/self-funding-rises-among-game-workers-as-layoffs-persist-and-union-interest-grows)

### Inferences
- A Creative Europe grant at EUR 200,000 with a 60–70% funding rate implies a total eligible project budget of roughly EUR 285,000–335,000 and a co-financing need of about EUR 85,000–135,000. That is a 2–4 person-team instrument, and the application presumes a registered company with a track record (eligibility rules not confirmed here).
- With a 50/50 median split after recoup on top of the store's cut, a developer who takes a median advance sees new income only after the publisher has recovered USD 300,000 from net revenue. For a solo developer with low costs, the Balatro pattern (finish most of the game unfunded, then sign for ports, localisation and marketing) keeps more of the upside.
- Crowdfunding worked for Backpack Hero after a playable free demo had already found an audience; the demo came first, the campaign second.

### Gaps
- **Not researched (search budget exhausted):** Swedish regional and incubator options, Nordic programmes, Vinnova, Almi, the investor scene, platform deals, Kickstarter category statistics, and named publishers' terms.
- A PC Gamer reference piece on what good and bad indie publishing deals look like appeared in results but was not opened: [PC Gamer](https://www.pcgamer.com/what-a-good-and-bad-indie-game-publishing-deal-looks-like).
- *Unverified leads — Sweden/Nordics (researcher recollection; verify every item):*
  - Sweden has no national game-specific production grant comparable to Denmark's, Norway's or Finland's schemes; support is regional and through incubators.
  - Incubators and clusters to check: Sweden Game Arena / Science Park Skövde (game start-up incubator, formerly The Game Incubator), Arctic Game (northern Sweden), East Sweden Game (Linköping), Game Habitat (Malmö), Sting (Stockholm).
  - General start-up instruments: Vinnova grants for innovative start-ups, Almi loans.
  - Nordic Game Program funding and the Nordic Game Discovery Contest are believed to have ended some years ago; the Nordic Game conference in Malmö continues. Confirm current status.
  - Swedish publishers and investors to check: Raw Fury (Stockholm; published its contract templates openly), Coffee Stain Publishing, Thunderful, Kinda Brave, Behold Ventures, Nordisk Games.
  - Industry statistics: Dataspelsbranschen's annual Game Developer Index.
- *Unverified leads — platform deals:* Apple Arcade was widely reported in 2024 to have cut upfront payments and cancelled projects; Netflix scaled back its games slate in 2024–2025; Epic has said it funds far fewer exclusives; the Epic Games Store launched on mobile in 2024 with a 0% cut on a first tranche of yearly revenue from mid-2025. None of this was checked and the 2026 state is unknown.

---

## 4. State of the indie funding market 2024–2026 and what publishers want before signing

### Takeaway
Survey data confirms a prolonged labour-market contraction (28% of respondents laid off in the past two years in the January 2026 GDC survey) and a shift toward self-funding; the claim that mid-tier publishing deals have become rarer and worse comes from a single 2026 blog and should be presented as anecdote. Guides agree that a playable vertical slice plus audience evidence (wishlists, demo traction) is now the entry ticket.

### Cited Findings
- GDC 2026 State of the Game Industry (published January 2026, about 2,300 responses): 28% of respondents had been laid off in the past two years; another summary says 50% reported layoffs at their employer in the past year. — [GDC](https://gdconf.com/article/gdc-2026-state-of-the-game-industry-reveals-impact-of-layoffs-generative-ai-and-more/); [Business Wire, 29 Jan 2026](https://www.businesswire.com/news/home/20260129438528/en)
- One third of US games industry workers were laid off in the last two years (same survey, US subset). — [PC Gamer](https://www.pcgamer.com/gaming-industry/one-third-of-us-games-industry-workers-were-laid-off-in-the-last-2-years-gdc-survey-says)
- Self-funding is rising among game workers as layoffs persist. — [Pocket Gamer.biz](https://www.pocketgamer.biz/self-funding-rises-among-game-workers-as-layoffs-persist-and-union-interest-grows)
- A separate Game Developer article refers to an edition covering over 2,600 professionals with slightly different figures; it may be a later survey wave. — [Game Developer](https://www.gamedeveloper.com/business/layoffs-ai-and-next-gen-what-2-600-game-professionals-told-gdc-this-year)
- Single-blog claim (2026): "Indie publishing deals at the $200k–$500k tier are rarer in 2026. Publishers are doing fewer deals, demanding more vertical-slice evidence, and offering worse terms." The search extract did not say which of these pages made the claim; no dataset is given. — [A+ Games Studio](https://aplusgamesstudio.com/blog/how-to-fund-an-indie-game); [VGKami](https://vgkami.com/indie-game-funding-in-publishers-crowdfunding-grants-and-bootstrapping-compared/); [Fungies](https://fungies.io/indie-game-funding/)
- What publishers want, per 2026 pitching guides (blogs, some selling pitch services): most publishers and investors require at least a vertical slice or polished prototype — "a short, polished segment, usually 5–20 minutes, that looks and plays like the finished game"; "publishers fund risk reduction, not passion", so wishlists, a community or a strong demo matter as much as the idea; pitch with a slice and a Coming Soon page 9–18 months before the target release; be able to explain how the game makes money. — [Generalist Programmer](https://generalistprogrammer.com/tutorials/how-to-pitch-a-game-to-publishers); [Gameloom](https://gameloom.ai/blog/how-to-pitch-a-game-to-publishers); [Mad Octopus](https://madoctopus.fun/blog/indie-game-publishers-accepting-submissions-2026/); [Outlook Respawn](https://respawn.outlookindia.com/gaming/gaming-guides/how-to-pitch-your-game-to-a-publisher-a-first-time-devs-guide)
- Real cases consistent with "prove it first": Playstack signed Balatro after seeing a playable build on Steam; Cobalt Core's developers had a prototype and signed quickly after contacting only a few publishers. — [PC Gamer](https://pcgamer.com/games/card-games/balatro-publisher-playstack-only-discovered-it-because-they-had-a-guy-checking-all-the-new-releases-on-steam-every-day-i-saw-the-game-the-day-it-went-up-on-steam); [Turn Based Lovers](https://turnbasedlovers.com/10-turns-interview/with-cobalt-core-devs/)
- Publisher instability is a risk in itself: the publisher handling Slay the Spire's ports shut down, leaving the developers in a "murky" position; Playstack's majority stake was sold to an investment company. — [PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-devs-werent-going-to-make-a-sequel-but-then-the-publisher-handling-the-first-games-ports-shut-down-and-things-got-very-murky/); [Engadget](https://engadget.com/2184279/a-private-equity-company-has-acquired-balatro-publisher-playstack)

### Inferences
- A wishlist count alone is weak evidence of what a publisher will do: Balatro had only a few dozen wishlists early in its Steam beta, the period in which Playstack's scout found it, and it was signed on the strength of playing the build.
- For a solo developer the realistic sequence is: self-fund to a public demo, then approach publishers with demo metrics, rather than seek funding on a pitch deck.

### Gaps
- No quantitative data found on 2024–2026 advance sizes versus earlier years, on the number of deals signed per year, or from named publishers. The "worse terms" claim rests on one blog.
- Benchmarks for "good" demo metrics (median playtime, wishlist conversion, Steam Next Fest results) were not retrieved.

---

## 5. Production phases and typical durations

### Takeaway
The reference games share one pattern: a prototype built in days to weeks (game jam, paper cards or Tabletop Simulator), roughly six months to prove the core loop, then 18–30 months of content production and balancing, with a public demo or Early Access used as the balancing instrument. No source giving standard phase durations for the genre was retrieved; the durations below are derived from the individual histories.

### Cited Findings
- **Paper/physical first.** Wildfrost began as a paper card game and a physical version was made first to test mechanics; Cobalt Core used a paper prototype and Tabletop Simulator; Slay the Spire had "some early physical prototyping"; Hearthstone's two designers iterated with a Flash prototype and physical replicas. — [MCV/Develop](https://mcvuk.com/business-news/when-we-made-wildfrost/); [Turn Based Lovers](https://turnbasedlovers.com/10-turns-interview/with-cobalt-core-devs/); [Game Developer](https://www.gamedeveloper.com/disciplines/road-to-the-igf-mega-crit-games-i-slay-the-spire-i-); [Hearthstone Wiki](https://hearthstone.wiki.gg/wiki/Design_and_development_of_Hearthstone)
- **Game-jam origin.** Monster Train (company-wide jam, September 2018), Dicey Dungeons (7-day roguelike jam, 2018), Inscryption (48-hour Ludum Dare entry, late 2018). — [Digitally Downloaded](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html); [Game Developer](https://www.gamedeveloper.com/disciplines/road-to-the-igf-cavanagh-houston-dobbe-s-i-dicey-dungeons-i-); [Game Developer](https://www.gamedeveloper.com/design/how-game-jam-sacrifices-became-inscryption)
- **Prototype-to-production gate.** Wildfrost: March 2020 start, "full development" from September 2020. Hearthstone: a Flash prototype after about a year "survived to a surprising degree into the finished product". — [MCV/Develop](https://mcvuk.com/business-news/when-we-made-wildfrost/); [Hearthstone Wiki](https://hearthstone.wiki.gg/wiki/Design_and_development_of_Hearthstone)
- **Signal that the prototype has the fun.** LocalThunk realised Balatro was special when a friend turned out to have played it for 20, 30 or 40 hours. — [PC Gamer](https://www.pcgamer.com/games/roguelike/localthunk-had-made-hobby-games-in-the-past-but-realized-balatro-was-something-special-when-a-friend-revealed-he-had-played-it-for-20-30-or-40-hours)
- **Free public build early.** Dicey Dungeons had a free in-progress version online from March 2018; Backpack Hero had a free itch.io demo on 31 January 2022, about three months before its Kickstarter and six and a half months before Early Access. — [Wikipedia: Dicey Dungeons](https://en.wikipedia.org/wiki/Dicey_Dungeons); [Wikipedia: Backpack Hero](https://www.wikipedia.org/wiki/Backpack_Hero); [itch.io devlog index](https://thejaspel.itch.io/backpack-hero/devlog)
- **Steam Next Fest demo about six months before launch.** Wildfrost: Next Fest October 2022, launch April 2023. — [Press release](https://thegg.net/press-releases/the-beautiful-deck-building-roguelike-wildfrost-will-be-playable-during-steam-next-fest-october-2022/)
- **Early Access as the balance phase.** Slay the Spire used metrics from early in development and through "over a year of constant updates" in Early Access; Monster Train combined internal playtests, private and public betas and data collection; Slay the Spire 2 plans one to two years of Early Access. — [Game Developer](https://www.gamedeveloper.com/design/learn-i-slay-the-spire-i-s-metrics-driven-approach-to-game-balancing-at-gdc-2019); [Film Stories](https://filmstories.co.uk/gaming/monster-train-literally-a-train-full-of-monsters/); [PC Gamer](https://www.pcgamer.com/games/card-games/i-dont-want-sloppy-spire-2-slay-the-spire-2-dev-teases-exciting-updates-rejects-the-concept-of-deadlines/)
- **Overproduce, then cut.** Slay the Spire 2 considered 100–200 cards per character to ship around 60 each. — [PC Gamer](https://www.pcgamer.com/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process)
- **Vertical slice definition for pitching:** 5–20 minutes that look and play like the finished game, shown 9–18 months before release. — [Generalist Programmer](https://generalistprogrammer.com/tutorials/how-to-pitch-a-game-to-publishers); [Mad Octopus](https://madoctopus.fun/blog/indie-game-publishers-accepting-submissions-2026/)
- **Engine changes are expensive.** Slay the Spire 2 scrapped two years of work to move to Godot. — [Kotaku](https://kotaku.com/slay-the-spire-2-unity-godot-balance-changes-review-bomb-mega-crit-2000687181)

### Inferences
Phase structure derived from the histories above (durations are the researcher's synthesis, not a published standard):

| Phase | What it produces | Duration seen in reference games |
|---|---|---|
| Concept and paper prototype | Rules on index cards or Tabletop Simulator | Days to a few weeks (48 hours to 7 days for the jam-born games) |
| Digital prototype ("find the fun") | One playable combat loop with placeholder art | About 3–6 months (Wildfrost 6 months to "full development"; Dicey Dungeons about 3 months to announcement) |
| Vertical slice / public demo | 5–20 polished minutes; one class or deck | Usually falls 6–12 months into the project; the demo precedes funding (Backpack Hero, Balatro) |
| Content production | Full card pool, enemies, classes, meta-progression, UI | 12–24 months for 1–4 people |
| Closed beta / Early Access / soft launch | Balance from telemetry, community | 14–28 months where Early Access is used; near zero for games that launched straight to 1.0 (Balatro, Wildfrost, Cobalt Core) |
| Launch and ports | 1.0, console and mobile versions, localisation | Ports and localisation are often the publisher's contribution |
| Post-launch | Balance patches, free updates, paid expansions | Years (see section 8) |

- The cards-per-character figure implies that designing and testing roughly two to three times the shipped card count is normal, which is a main driver of the production phase.
- For a Hearthstone-style board with minions, the Hearthstone history is a warning about prototype length: the core rules took two designers well over a year to settle, even with Blizzard's resources.

### Gaps
- Common scope-control advice (How To Market A Game's "make small games", Steam Next Fest benchmarks, demo-first strategies) was **not retrieved**.
- No source with explicit phase budgets or milestone schedules for a card roguelite was found.
- Mobile-specific phases (soft launch in test markets, closed testing tracks) were not researched. *Unverified lead:* new personal Google Play developer accounts must run a closed test with a minimum number of testers for 14 days before production release — check current rules.

---

## 6. Solo and part-time feasibility

### Takeaway
Solo-made deckbuilder roguelites exist and some are among the genre's biggest successes, but the documented cases took roughly 2–4+ years, leaned on an art collaborator or a publisher for the parts outside the developer's skill, and in the best-documented case (Balatro) came with crunch and health problems.

### Cited Findings
- Balatro: about 26 months, started as a hobby alongside an IT job, with a break of a few months in 2022; the developer reported "super crunch mode" and physical and mental health effects. Localisation and console ports came from the publisher. — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception); [GamesRadar](https://gamesradar.com/games/roguelike/i-was-in-super-crunch-mode-balatro-creator-opens-up-on-the-toll-the-stress-of-indie-development-took-on-his-physical-and-mental-health); [Wikipedia: Balatro](https://en.wikipedia.org/wiki/Balatro_(video_game))
- LocalThunk "just wanted to be left alone to make his game" and found the reception overwhelming. — [PC Gamer](https://www.pcgamer.com/games/card-games/balatros-localthunk-isnt-trying-to-pull-a-banksy-he-just-wanted-to-be-left-alone-to-make-his-game); [Nintendo Life](https://nintendolife.com/news/2025/03/i-felt-totally-overwhelmed-balatro-dev-releases-development-timeline)
- Vault of the Void: a professional concept artist with no prior programming knowledge; "4+ years of learning" including nearly two years of Early Access; over 100,000 copies. — [Games Press](https://gamespress.com/Cleanse-The-Corruption-in-Roguelike-Deckbuilder-Vault-of-the-Void-Rele); [Pocket Gamer](https://www.pocketgamer.com/vault-of-the-void/coming-soon)
- Slice & Dice: a developer with Android releases since 2015, working with a collaborator; three major versions over about three years; over 1 million Google Play installs. — [AppBrain](https://www.appbrain.com/dev/Tann/); [itch.io devlog](https://tann.itch.io/slice-dice/devlog/552747/still-working)
- Luck Be a Landlord: solo developer who had made several small titles first; YouTube coverage (hundreds of videos) contributed heavily to sales. — [Game Developer press release](https://www.gamedeveloper.com/press-release/roguelike-deckbuilder-luck-be-a-landlord-crushes-capitalism-on-consoles-feb-6-2025); [TrampolineTales press kit](https://www.trampolinetales.com/lbal/presskit)
- The same developer's smaller games earn a few thousand dollars each (about USD 4,500 for one title). — [TrampolineTales blog](https://blog.trampolinetales.com/whats-the-password-is-now-profitable-budget-breakdown/)
- Solo origin, then a team: Dicey Dungeons started solo and added an artist, musician, writer, second programmer and PR person within one to two months; Inscryption had a separate composer. — [Nintendo Life](https://www.nintendolife.com/news/2021/01/feature_dicey_dungeons_terry_cavanagh_and_chipzel_on_inspirations_characters_and_the_crystal_maze); [Wikipedia: Inscryption](https://en.wikipedia.org/wiki/Inscryption)
- Scope pressure is real even for experienced teams: Slay the Spire 2's "incredibly destructive" card-cutting, and Balatro's joker count growing from 120 to 150 on a misunderstanding. — [PC Gamer](https://www.pcgamer.com/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process); [PC Gamer](https://www.pcgamer.com/games/card-games/balatro-was-only-supposed-to-have-120-jokers-but-instead-of-correcting-a-publisher-mistake-localthunk-just-made-30-more-of-them/)

### Inferences
- The roles solo developers in these cases did **not** do themselves: art (Dicey Dungeons brought in an artist; Slice & Dice has a collaborator whose role was not confirmed), music (Dicey Dungeons, Inscryption), localisation and porting (Balatro via publisher), PR (Dicey Dungeons). Programming and design stayed with the founder in every case.
- Most successful solo cases had prior shipped games (tann since 2015, DiIorio's earlier small titles, Cavanagh, Mullins, LocalThunk's hobby games). A first-ever game reaching this standard is the exception; Vault of the Void is the one first-project example and took the longest.
- At nights-and-weekends pace, the 26–48 month full-effort timelines above stretch further. A plan that assumes less than two years part-time to a polished 1.0 has no precedent in this sample.
- The requester's design (mana, minions on a board, hero health) is closer in rules complexity to Hearthstone or Monster Train than to Balatro. Board state, targeting, enemy AI and minion animations add engineering and art that the lean solo examples (Balatro, Luck Be a Landlord, Slice & Dice) avoided through their design.

### Gaps
- No survey data on solo-developer completion or burnout rates was retrieved.
- Search results listed two solo postmortems that were not opened: a Steam launch retrospective for Bramble Royale ([Slothwerks](https://slothwerks.substack.com/p/bramble-royale-steam-launch-retro)) and a Hacker News post by a laid-off Meta engineer with a "minor hit on Steam" ([HN mirror](https://hn.nuxt.dev/item/43186406)).

---

## 7. Impact of AI tools on indie production cost and time (2025–2026)

### Takeaway
About a third or more of game professionals now use generative AI at work, while sentiment has turned sharply negative: 52% said in the January 2026 GDC survey that it harms the industry, up from 30% and 18% in the two previous years. No measured productivity figures or documented indie cases were retrieved, so any time-saving assumption in the scenarios is unsupported by sources here.

### Cited Findings
- GDC 2026 State of the Game Industry: 52% of respondents said generative AI is having a negative impact on the industry (30% the year before, 18% the year before that); about 7% see a positive impact, down from 13% in the 2025 report. — [GDC](https://gdconf.com/article/gdc-2026-state-of-the-game-industry-reveals-impact-of-layoffs-generative-ai-and-more/); [80 Level](https://80.lv/articles/gdc-survey-over-50-of-game-devs-say-generative-ai-harms-industry)
- Usage: over one third (36%) of game industry professionals use generative AI tools as part of their job. — [GDC](https://gdconf.com/article/gdc-2026-state-of-the-game-industry-reveals-impact-of-layoffs-generative-ai-and-more/); [GameDev.net](https://gamedev.net/news/1371-gdc-survey-reveals-layoffs-up-6-36-of-industry-using-ai-and-overwhelming/)
- Conflicting figures in other coverage: 40% using generative AI (up from 36%) and 55% saying the impact is negative. This may be a later survey wave. — [80 Level](https://80.lv/articles/gdc-2026-survey-55-of-developers-consider-ai-s-impact-on-games-negative/); [Game Developer](https://www.gamedeveloper.com/business/layoffs-ai-and-next-gen-what-2-600-game-professionals-told-gdc-this-year)
- Respondent quotes in survey coverage: "AI is theft"; "I have to use it otherwise I'll get fired". — [Wccftech](https://wccftech.com/ai-is-theft-i-have-to-use-it-otherwise-ill-get-fired-gdc-reports-one-third-of-game-workers-are-using-genai-for-daily-tasks//amp/)
- Localisation is one cost item where AI is already lowering prices: "AI-driven price erosion is reducing cost per word faster than content volume can grow". — [Allcorrect](https://allcorrectgames.com/insights/game-text-localization-market-2025-revenue-estimates-and-key-trends/)

### Inferences
- With peer sentiment this negative, visible AI-generated art or audio carries a reputational risk with press, other developers and the core audience of this genre; AI-assisted code is invisible to players and is the lower-risk use.
- For a programmer-led solo project, the roles AI does not replace are the ones the solo comparables outsourced anyway (art, music), so AI coding help shortens the part the founder was already able to do.

### Gaps
- **Not retrieved:** measured productivity gains for programming, Unity or other vendor reports, the breakdown of AI use by discipline, player-backlash cases, store disclosure rules, and documented indie cases built with AI assistants.
- *Unverified leads (verify before use):* Steam has required disclosure of AI-generated content on store pages since January 2024, and the share of new releases disclosing it rose steeply through 2025; a 2025 controlled study by METR found experienced open-source developers were slower with AI tools on their own codebases while believing they were faster, whereas vendor studies on isolated tasks report large speed-ups; several 2025 releases drew backlash or lost awards over undisclosed generative-AI assets.

---

## 8. Ongoing costs after launch

### Takeaway
In this genre, launch is roughly the midpoint: the documented games kept a team working for two to five years after first release on balance patches, major free versions, paid expansions and ports. Hard cost figures for live support, servers and annual platform-compliance work were not retrieved.

### Cited Findings
- Slay the Spire: more than a year of "constant updates and changes" during Early Access. — [Game Developer](https://www.gamedeveloper.com/design/learn-i-slay-the-spire-i-s-metrics-driven-approach-to-game-balancing-at-gdc-2019)
- Slay the Spire 2: one to two more years of Early Access planned after the March 2026 launch; work since launch has been mostly bug fixing, reworks, balancing and polish; a balance patch drew a wave of negative Steam reviews and was partly reverted, followed by a public beta branch. — [PC Gamer](https://www.pcgamer.com/games/card-games/i-dont-want-sloppy-spire-2-slay-the-spire-2-dev-teases-exciting-updates-rejects-the-concept-of-deadlines/); [Kotaku](https://kotaku.com/slay-the-spire-2-unity-godot-balance-changes-review-bomb-mega-crit-2000687181)
- Peglin: 28 months from Early Access to 1.0; the team grew from four to six during that period; mobile came one year after PC, consoles in May 2025. — [TouchArcade](https://toucharcade.com/2023/09/11/pegilin-future-content-dlc-pricing-features-cross-save-steam-early-access-community-console-ports-interview/); [Wikipedia: Peglin](https://en.wikipedia.org/wiki/Peglin)
- Slice & Dice: major versions 2.0 (October 2022) and 3.0 (March 2024) after the 2021 release. — [itch.io devlog](https://tann.itch.io/slice-dice/devlog)
- Dawncaster: paid expansion packs since the 2021 mobile launch (a fan wiki counts three, probably out of date) and a Steam version in February 2026. — [TV Tropes](https://tvtropes.org/pmwiki/context.php?groupname=VideoGame&title=Dawncaster); [Games Press](https://www.gamespress.com/Dawncaster-asks-What-if-your-favorite-RPG-is-a-card-game)
- Monster Train 2: public roadmap of updates and DLC after launch; the studio CEO explained why the first game needed a sequel rather than more DLC. — [PCGamesN](https://www.pcgamesn.com/monster-train-2/roadmap-updates-dlc); [Gamepressure](https://www.gamepressure.com/newsroom/shiny-shoe-ceo-mark-cooke-explains-why-monster-train-needed-a-seq/zd8975)
- Cobalt Core: a 1.1 content update after launch, on Steam first and Switch later. — [Brace Yourself Games](https://braceyourselfgames.com/category/cobalt-core-news)
- Premium mobile price erosion: Monster Train on iOS launched at USD 9.99, dropped to 7.99 in December 2022 and was 5.99 by June 2023. — [TouchArcade](https://toucharcade.com/2023/06/05/monster-train-mobile-price-discount-ipad-iphone-strategy-roguelike-deck-builder-card/)
- Live-service contrast: Legends of Runeterra cost "significantly more to develop and support than it generates" and was cut back to its single-player mode. — [Dot Esports](https://dotesports.com/lor/news/legends-of-runeterra-to-be-drastically-scaled-back-due-to-financial-shortcomings)
- Each store-compliance QA pass is quoted at USD 1,500–5,000 by one vendor guide. — [GameDevOutsourcing](https://www.gamedevoutsourcing.com/blog/game-qa-outsourcing-cost)

### Inferences
- A single-player, offline, premium design has no mandatory server cost; the recurring costs are people's time (balance, content, community) plus re-localisation and re-testing of every content update. The Runeterra case shows why multiplayer and live-service scope should be excluded for a small team.
- Budget at least 12–24 months of post-launch work for one or two people if the game finds an audience; in the reference set this period is where most of the eventual revenue was earned (Peglin, Slay the Spire, Dawncaster).
- Balance changes after launch carry review risk even for the genre leader, which argues for a beta branch or test track before pushing changes to all players.

### Gaps
- **Not retrieved:** community-management costs, server/backend costs (cloud saves, analytics, leaderboards), DLC pricing and cadence details for Dawncaster and Monster Train, and Slay the Spire's free post-launch updates.
- *Unverified leads — mobile platform upkeep:* Google Play requires apps to target a recent Android API level each year (deadline around the end of August) or updates are blocked; Apple requires builds with the current SDK from each spring; app-store trader-status and privacy declarations must be kept current for EU distribution. These create a small but unavoidable yearly maintenance task even for a finished game. Verify the 2026 rules.

---

## 9. Statistical reality check

### Takeaway
The only aggregate figure found says the median indie game on Steam costs more to make than it earns (USD 30,000–60,000 including the developer's time against USD 5,000–15,000 lifetime gross), and it comes from a low-reliability source. The comparable games in these notes are all survivors, with outcomes spanning from a few thousand dollars to five million copies.

### Cited Findings
- Median indie game on Steam: about USD 30,000–60,000 cost including opportunity cost versus roughly USD 5,000–15,000 lifetime gross revenue (commercial blog; methodology not shown). — [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-game-development-costs)
- Developers quoted by GamesRadar describe hits like Balatro as "the exception". — [GamesRadar](https://www.gamesradar.com/games/most-players-have-no-idea-how-much-games-cost-to-make-and-everythings-more-expensive-than-people-think-devs-say-as-indie-hits-like-balatro-are-the-exception)
- Outcome ladder for the genre, from the cases in section 1:
  - About USD 4,500 net for a small solo title (1,000 Steam + 200 mobile copies). — [TrampolineTales blog](https://blog.trampolinetales.com/whats-the-password-is-now-profitable-budget-breakdown/)
  - Over 100,000 copies: Vault of the Void (solo). — [Pocket Gamer](https://www.pocketgamer.com/vault-of-the-void/coming-soon)
  - Over 250,000 mobile downloads in about five years: Dawncaster (premium mobile). — [Games Press](https://www.gamespress.com/Dawncaster-asks-What-if-your-favorite-RPG-is-a-card-game)
  - Over 400,000 copies in the first Early Access year: Peglin. — [TouchArcade](https://toucharcade.com/2023/09/11/pegilin-future-content-dlc-pricing-features-cross-save-steam-early-access-community-console-ports-interview/)
  - 500,000 copies: Monster Train 2. — [PCGamesN](https://www.pcgamesn.com/monster-train-2/roadmap-updates-dlc)
  - 700,000 in Early Access and over 1 million in the first year: Slay the Spire. — [GamesBeat](https://gamesbeat.com/slay-the-spire-has-china-to-thank-for-launching-its-700000-sales-in-steam-early-access/); [Game Developer](https://www.gamedeveloper.com/design/learn-i-slay-the-spire-i-s-metrics-driven-approach-to-game-balancing-at-gdc-2019)
  - Over 1 million Google Play installs: Slice & Dice; over 3 million downloads claimed: Pirates Outlaws. — [AppBrain](https://www.appbrain.com/dev/Tann/); [Games Press](https://www.gamespress.com/Pirates-Outlaws-2-Heritage-Drops-Anchor-on-Steam-Early-Access-Today)
  - 5 million copies: Balatro; 5 million in one month: Slay the Spire 2. — [Windows Central](https://www.windowscentral.com/gaming/the-numbers-on-that-page-made-no-sense-balatro-developer-recalls-his-amazement-at-selling-50-000-copies-of-his-game-which-went-on-to-sell-5-million); [PCGamesN](https://www.pcgamesn.com/slay-the-spire-2/roadmap-neowsletter-april-2026)
- Discovery is fragile: Balatro had only 48 wishlists at the end of an early month of its Steam beta and was found because a publisher scout happened to check new Steam pages daily; Slay the Spire's breakout is credited to Chinese players and streamers; Luck Be a Landlord's sales to YouTube coverage. — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception); [GamesBeat](https://gamesbeat.com/slay-the-spire-has-china-to-thank-for-launching-its-700000-sales-in-steam-early-access/); [Game Developer press release](https://www.gamedeveloper.com/press-release/roguelike-deckbuilder-luck-be-a-landlord-crushes-capitalism-on-consoles-feb-6-2025)
- Competitive pressure inside the genre: another publisher was "sweating" over its own card roguelike as Balatro took over. — [GamesRadar](https://gamesradar.com/games/roguelike/i-looked-it-up-and-said-ah-f-as-balatro-took-over-the-world-another-publisher-was-sweating-over-its-own-card-roguelike-which-localthunk-then-promoted-himself)

### Inferences
- The ladder is survivorship-biased: every game on it is one that got press coverage. The Steam Page Analyzer median (revenue below cost) is the better guide to the typical outcome, with the caveat about its reliability.
- "Downloads" and "installs" on mobile are not paid copies (Slice & Dice and Pirates Outlaws have free entry points), so they cannot be converted to revenue from these sources.
- Streamer and video coverage was the stated breakout mechanism in three of the cases, which makes watchability of runs a commercial requirement and marketing time a real budget line.

### Gaps
- **Not retrieved:** the share of indie games that recoup their costs; median and percentile revenue for Steam games from Gamalytic, VG Insights or GameDiscoverCo; revenue for premium mobile games; How To Market A Game genre benchmarks for deckbuilder roguelites; wishlist-to-sales conversion benchmarks.
- *Unverified leads:* VG Insights has reported that more than half of indie games on Steam never earn more than a few thousand dollars in lifetime revenue; How To Market A Game has repeatedly ranked roguelike deckbuilders among the better-performing indie genres on Steam by median revenue while warning that the category has become crowded; annual Steam releases are now in the high tens of thousands. All three need current figures and sources.

---

## 10. Swedish practicalities (brief)

### Takeaway
Nothing on Swedish salaries, company forms or VAT handling was retrieved because the search budget ran out before this batch; the only related confirmed fact is that the nearest mobile comparable, Dawncaster, is sold through a limited company (a Dutch B.V.).

### Cited Findings
- Dawncaster's publisher of record on Google Play is Wanderlost Interactive B.V., a limited-liability company. — [Google Play listing](https://play.google.com/store/apps/details?id=games.WanderlostInteractive.Dawncaster&hl=en_IN)
- When Balatro attracted a publisher, LocalThunk hired a lawyer and set up a business before signing. — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception)

### Inferences
- A solo developer can start without a company and incorporate when a contract or meaningful revenue appears, as LocalThunk did; legal fees for contract review belong in the budget at that point.

### Gaps
- **Not researched:** Swedish developer salaries and contractor rates, aktiebolag versus enskild firma for app-store sales, and store VAT handling. Reliable sources to check: Skatteverket, Bolagsverket, verksamt.se, Statistics Sweden (SCB) salary statistics, Dataspelsbranschen, and the trade unions' salary data.
- *Unverified leads (researcher recollection; confirm with the authorities above):*
  - An aktiebolag requires SEK 25,000 in share capital and limits personal liability; an enskild firma needs no capital but the owner is personally liable.
  - Employer social contributions are 31.42% on top of gross salary, so an employee costs the company roughly 1.4–1.5 times the gross salary once pension and overheads are included.
  - Software developer salaries in Sweden average around SEK 50,000 per month across industries, with game studios generally paying somewhat less; a fully loaded budgeting figure of about SEK 60,000–85,000 per person-month is the researcher's rough estimate, not a sourced number.
  - Apple, Google and Steam act as the seller to consumers for digital goods and collect and remit VAT on those sales, paying the developer net of VAT and their commission; the developer still has to register and account for the income.

---

## 11. Building blocks for the three scenarios (solo / 2–4 people / 8–15 people)

### Takeaway
The sourced histories support a duration range for each scenario and a set of real analogues; they do not support a sourced total cost, because no comparable has a public budget. Cost ranges must therefore be built as person-months × an assumed monthly cost plus the priced external items (localisation, QA), and be labelled as a model.

### Cited Findings
- **Scenario A analogues (solo or solo + one collaborator):** Balatro, ~26 months, hobby then full-time, publisher added ports and localisation; Vault of the Void, 4+ years including ~2 years of Early Access; Slice & Dice, ongoing since 2021 with a collaborator; Luck Be a Landlord, solo. — [PC Gamer](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception); [Games Press](https://gamespress.com/Cleanse-The-Corruption-in-Roguelike-Deckbuilder-Vault-of-the-Void-Rele); [itch.io devlog](https://tann.itch.io/slice-dice/devlog); [TrampolineTales press kit](https://www.trampolinetales.com/lbal/presskit)
- **Scenario B analogues (2–4 people):** Slay the Spire, 2 founders, ~2.5 years to Early Access; Wildfrost, 2 people, ~37 months, publisher-backed; Cobalt Core, 2 people, ~24 months, publisher-backed; Dawncaster, 2 core + contributors, self-published on mobile; Peglin, 4 people to Early Access; Backpack Hero, ~3 people, USD 223,000 crowdfunding. — [Edge via PressReader](https://www.pressreader.com/australia/edge/20190620/282351156287993); [MCV/Develop](https://mcvuk.com/business-news/when-we-made-wildfrost/); [Game Developer](https://gamedeveloper.com/design/how-cobalt-core-makes-movement-as-exciting-as-fighting-in-its-roguelike-deckbuilder-combat); [MobyGames](https://www.mobygames.com/game/200946/dawncaster/); [Shacknews](https://shacknews.com/article/127914/peglin-developer-talks-making-the-game-with-a-four-person-team); [Press release](https://www.24-7pressrelease.com/press-release/491107/indie-game-backpack-hero-smashes-kickstarter-goal)
- **Scenario C analogues (8–15+ people):** Hearthstone, 15 people until late closed beta, about six years from team formation to release; Shiny Shoe, 19-person studio in 2025 (Monster Train 2); Second Dinner, 5 people growing toward 10–15 on USD 30 million. — [Hearthstone Wiki](https://hearthstone.wiki.gg/wiki/Team_5); [Gamepressure](https://www.gamepressure.com/newsroom/shiny-shoe-ceo-mark-cooke-explains-why-monster-train-needed-a-seq/zd8975); [Game Developer](https://gamedeveloper.com/game-platforms/second-dinner-grabs-marvel-partnership-and-30m-investment-for-inaugural-game)
- **Funding yardstick:** publisher advances range USD 20,000 to over USD 6 million; median USD 300,000, average USD 674,861. — [GameDev Reports summary](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in)
- **Main cost driver:** wages / labour over time. — [GamesRadar](https://www.gamesradar.com/games/most-players-have-no-idea-how-much-games-cost-to-make-and-everythings-more-expensive-than-people-think-devs-say-as-indie-hits-like-balatro-are-the-exception)
- **Priced external items:** localisation USD 0.10–0.18 per word per language; outsourced QA USD 15–50 per tester-hour or USD 1,000–15,000 per cycle; store-compliance pass USD 1,500–5,000. — [Voxbooster](https://voxbooster.com/blog/game-localization-statistics-2026); [GameDevOutsourcing](https://www.gamedevoutsourcing.com/blog/game-qa-outsourcing-cost)

### Inferences
All cost figures below are a **model built by the researcher**. Person-month counts come from the analogues; the monthly-cost assumptions are not sourced.

| | A. Solo, nights and weekends | B. Indie team of 2–4 | C. Funded studio of 8–15 |
|---|---|---|---|
| Calendar time to 1.0 | 2.5–4+ years (full-time solo analogues took 2–4 years; part-time is slower) | 2–3.5 years | 2–3 years, plus pre-production |
| Effort | About 1 person-year per 2–3 calendar years of evenings; 2–4 person-years in total | 48–144 person-months | 190–540 person-months |
| Cash cost if labour is unpaid | External items only: localisation USD 5,000–54,000 (often deferred or carried by a publisher), QA and compliance USD 4,500–15,000, plus art and music (not priced here) | Same external items, larger art and audio share | — |
| Labour cost at the publisher-advance yardstick (USD 4,200–9,400 per person-month, derived from the Voyer median and average for 3 people × 24 months) | — | USD 200,000–1.35 million | USD 0.8–5.1 million |
| Labour cost at the unverified Swedish assumption (SEK 60,000–85,000 per person-month fully loaded) | — | SEK 2.9–12.2 million | SEK 11.5–45.9 million |
| Typical funding seen in analogues | Own savings and day job; publisher late (Balatro) | Savings, publisher advance, crowdfunding, EUR 200,000 EU grant | Publisher or strategic investor |
| Main cost drivers | The developer's own time; card and UI art; number of languages | Headcount × months; length of Early Access; ports | Headcount × months; any multiplayer or live-service scope |

- **Biggest levers on cost:** (1) months of development, which scale with card count, number of classes and board/minion complexity; (2) how much art is bespoke illustration per card; (3) number of platforms at launch (mobile plus PC roughly doubles testing and store work); (4) number of languages; (5) whether Early Access or a long soft launch is used.
- **Scenario C is not supported by the genre's own evidence as a first project:** the 8–19 person examples are established studios or ex-Blizzard founders with tens of millions in backing, and Legends of Runeterra shows that card games at that cost level can fail to pay for themselves.
- The most common successful path in the sample is a hybrid of A and B: one or two people self-fund to a public demo, then add a publisher or collaborators for art, ports and localisation.

### Gaps
- No sourced monthly cost per developer (Sweden or elsewhere) and no sourced art or music prices, so scenario totals cannot be stated as findings.
- No sourced estimate of the extra effort a mana-and-minions board adds over a pure hand-of-cards design.
- No data on how much AI coding assistants shorten any of these timelines.
