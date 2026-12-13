# Core game design and content scope: anatomy of roguelite deckbuilders, and combining Hearthstone-style combat with a Slay-the-Spire-style run

> **Method note for the report writer (read first).** Research date: 13 December 2026.
> Two tool limits shaped these notes:
> 1. **Page fetching was blocked** for every host tried (en.wikipedia.org, gamedeveloper.com, slaythespire.wiki.gg, hearthstone.blizzard.com, www.gamesradar.com all failed DNS resolution: outside this session's allowed network domains). I stopped trying after five hosts, as instructed by the tool.
> 2. **The shared web-search budget (200 calls per turn across all agents) ran out** after 29 of my queries (the 30th, on marketing hooks, was refused). The last planned batches (hooks/marketing advice, AI playtesting, onboarding, Vault of the Void, Roguebook, Gwent: Rogue Mage, Gordian Quest, Marvel Snap, run durations) could not be searched.
>
> Consequences:
> - Every item under "Cited Findings" comes from a **search-engine result summary of the linked page**; I did not open the pages themselves. Treat exact wording of quotes as approximate, and spot-check any number that the report leans on.
> - Where I could not get a source, I did **not** put the claim under Cited Findings. Under "Gaps" I list **"Unverified recall"** items: things I know from background knowledge (cutoff mid-2026) with a confidence label. They are leads for verification, not sourced facts.
> - Content counts from store pages are "as listed on the store page when indexed"; the listing date is unknown unless stated.

---

## 1. Run structure of the reference games (acts, fights, map, node types, duration, reward cadence)

### Takeaway
The genre's skeleton is short and repeatable: 3 acts with a boss gate each (Slay the Spire), or a fixed chain of roughly 8 escalating encounters (Hearthstone Dungeon Run, Balatro's 8 antes), with a pick-one-of-three reward after every fight. Hearthstone Dungeon Run shows that Hearthstone rules work as a roguelite with only a 10-card starting deck and 8 linear fights and no map at all.

### Cited Findings

**Slay the Spire (StS, 1.0 on 23 Jan 2019)**
- Three acts: The Exordium, The City, The Beyond; each act ends in a boss. One wiki text counts each act as 17 floors long (this count includes the boss and post-boss floor; the search tool did not identify the exact wiki page) — [Slay the Spire wiki, Mechanics](https://slaythespire.wiki.gg/wiki/Mechanics)
- A secondary breakdown gives 15 map floors per act plus the boss, 6 starting nodes, 1 boss at the top, with edges forming a branching-and-merging directed graph — [saschb2b game-mechanics notes: map and nodes](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/map-and-nodes)
- The game first generates a 7x15 irregular isometric grid and draws paths through it — [Kosgames map generation guide](https://kosgames.com/slay-the-spire-map-generation-guide-26769/)
- Each floor is one of seven node types — [Slay the Spire wiki, Mechanics](https://slaythespire.wiki.gg/wiki/Mechanics)
- "?" nodes keep separate running probabilities for Monster, Shop and Treasure, reset to a base chance at the start of each act; whatever probability is left is an Event — [r/slaythespire thread, 8 Feb 2018 (mirror)](https://lr.eu.psf.lt/r/slaythespire/comments/7w51qz/almost_everything_about_question_mark_nodes)
- Node rates (older figures): Elite locations 8% rising to 16% from Ascension 1; Monster locations 53% dropping to 45% to compensate — [Kosgames map generation guide](https://kosgames.com/slay-the-spire-map-generation-guide-26769/)
- Fixed placements claimed by one secondary source: Act 1 floor 6 always Treasure, floor 9 always Rest Site, no Elite on the first 4 floors — [saschb2b map and nodes](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/map-and-nodes). **Conflict:** this does not match my recollection of the wiki (Treasure fixed at floor 9, Rest Site fixed at floor 15, Elites and Rest Sites not before floor 6). Verify on the wiki before publishing.
- Each character starts with a 10- or 12-card starter deck containing 1 to 2 unique starting cards — [Slay the Spire wiki, Mechanics](https://slaythespire.wiki.gg/wiki/Mechanics); [wiki, Cards](https://slaythespire.wiki.gg/wiki/Cards)
- Academic analysis of the map generator exists (uncertainty in StS procedural maps, 2025) — [arXiv 2504.03918](https://arxiv.org/html/2504.03918v1)

**Hearthstone Dungeon Run (Kobolds & Catacombs, Dec 2017)**
- A run is a 10-card starting deck and eight encounters of increasing difficulty — [Blizzard, Hearthside Chat with Dave Kosak](https://hearthstone.blizzard.com/en-us/news/21183937/hearthside-chat-with-dave-kosak-dungeon-runs)
- 48 bosses in the pool; a run meets 8 of them — [HearthPwn definitive guide](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run)
- Objective: defeat eight bosses of increasing difficulty — [Hearthstone Wiki, Dungeon Run](https://hearthstone.fandom.com/wiki/Dungeon_Run)
- Two treasure types: Passive Treasures and Playable Treasures — [HearthPwn guide](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run). Treasure picks come after the third, fifth and seventh bosses per Icy Veins (I recall a treasure after the first boss too; check) — [Icy Veins Dungeon Run guide](https://icy-veins.com/hearthstone/dungeon-run-guide-for-kobolds-and-catacombs)
- Dave Kosak: "Dungeon Runs play so fast, it doesn't feel bad to lose" — [GamesRadar](https://www.gamesradar.com/in-hearthstones-kobolds-catacombs-dungeon-runs-play-so-fast-it-doesnt-feel-bad-to-lose-says-blizzard)

**Balatro (1.0 on 20 Feb 2024)**
- Each ante has three rounds: Small Blind, Big Blind, Boss Blind, each with a target score. Small and Big Blinds can be skipped; the Boss Blind cannot. Beating the ante-8 Boss Blind wins the run; an Endless mode continues with exponentially harder blinds. So a standard run is 8 antes x 3 blinds = up to 24 rounds — [Wikipedia, Balatro](https://en.wikipedia.org/wiki/Balatro)
- Boss Blinds add a rule penalty (example: The Wall needs four times the base score instead of the usual boss multiple) — [Wikipedia, Balatro](https://en.wikipedia.org/wiki/Balatro)

**Monster Train (May 2020) and Monster Train 2 (21 May 2025)**
- Each run combines a primary and a supporting (allied) clan — [Steam, Monster Train](https://store.steampowered.com/app/1102190/Monster_Train/)
- Bosses carry modifiers so their abilities differ between runs — [PC Gamer review](https://www.pcgamer.com/monster-train-is-a-deckbuilder-that-tries-to-do-it-all-and-actually-pulls-it-off)
- 25 Covenant (difficulty) levels, the equivalent of StS Ascension (page attribution per search summary) — [TV Tropes, Monster Train](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/MonsterTrain); [PC Gamer review](https://www.pcgamer.com/monster-train-is-a-deckbuilder-that-tries-to-do-it-all-and-actually-pulls-it-off)
- Monster Train 2: between battles players pick artifacts with passive abilities — [AV Club review](https://www.avclub.com/monster-train-2-review-familiar-but-thrilling). Excluding secret clans there are 80 ways to start a run (clan and champion combinations) — [inkl / PC Gamer beginner's guide](https://www.inkl.com/news/monster-train-2-beginner-s-guide-tips-clans-and-new-features-explained)

**Wildfrost (2023)**
- A run starts with a tribe choice, then one of three randomly offered Leaders from that tribe — [Wildfrost Wiki](https://wildfrostwiki.com/Shademancers)
- Bosses have multiple phases; the final boss is the Frost Guardian — [Softpedia review](https://www.softpedia.com/reviews/games/pc/wildfrost-review-537186.shtml)

**Cobalt Core (2023)**
- The ship is crewed by three characters, each adding their own card set to the starting deck; progress is across a branching map with a boss at the end of each zone; artifacts come from bosses and certain map nodes — [Wikipedia, Cobalt Core](https://en.wikipedia.org/wiki/Cobalt_Core); [TurnBasedLovers review](https://turnbasedlovers.com/review/cobalt-core-review)

**Pirates Outlaws (mobile-first, 2019) and Pirates Outlaws 2 (Early Access)**
- Seven maps/chapters, each with its own difficulty — [Epic Games Store](https://store.epicgames.com/p/pirates-outlaws-a8cc60)
- Sequel in Early Access: first region has 5 areas of rising difficulty and 9 "sea masters" (bosses); the full version is planned as 3 chapters — [Steam, Pirates Outlaws 2: Heritage](https://store.steampowered.com/app/3025160)

**Legends of Runeterra: The Path of Champions** — see section 6.

### Inferences
- Two structural families exist. (a) **Branching map with node choice** (StS, Cobalt Core, Monster Train's two-track choice). (b) **Linear gauntlet with reward choice only** (Dungeon Run, Balatro). Family (b) is much cheaper to build and still replayable when the reward choices are rich. For a first mobile release, a linear or lightly branching chain of about 8 to 12 fights is a defensible minimum; a full StS-style map can come later.
- For a Hearthstone-rules fight (several minutes each, mana ramping from 1), run length is dominated by the number of fights. Dungeon Run chose 8; StS-style runs with 25 or more combats would be far too long at Hearthstone fight lengths. The fight count has to fall, or the fights have to shrink (lower health totals, faster mana).
- Dungeon Run's reward arithmetic (from the cited figures): 10 starting cards, 7 between-fight rewards before the eighth boss. The deck stays small, which keeps draws consistent and fights quick.

### Gaps
- **No sourced run durations** for any game (search budget ran out before the HowLongToBeat/wiki queries). 
- **No sourced run structure** for Dawncaster, Night of the Full Moon, Roguebook, or exact fight counts for Monster Train and Wildfrost.
- **Unverified recall (not checked this session):**
  - StS (high confidence): 3 energy and 5 cards drawn per turn; after every combat pick 1 of 3 cards (skippable); card rarity odds 60% common / 37% uncommon / 3% rare for normal fights and 50/40/10 for elites; elites drop a relic; act bosses offer 1 of 3 boss relics plus a rare card choice; rest sites offer heal 30% or upgrade one card; shops sell 5 class cards, 2 colourless cards, 3 relics, 3 potions and a card-removal service (75 gold, +25 per use); 3 potion slots; start-of-run choice of 1 of 4 "Neow" bonuses; optional Act 4 with final boss. A full 3-act run has roughly 25 to 30 combats and typically takes about 45 to 75 minutes (estimate).
  - Dungeon Run (high confidence): after each boss pick 1 of 3 "buckets" of 3 thematically linked cards; player hero health starts at 15 and grows by 5 per boss defeated; nine classes available from the start; no map, shop, gold or rest; no persistent rewards except a card back. Run length roughly 30 to 60 minutes (estimate).
  - Monster Train (high confidence): 8 battles ("rings") with bosses at rings 3, 6 and 8, optional ninth with The Last Divinity DLC; between battles a choice of two tracks, each with shop/upgrade/artifact/event nodes; 3 ember and 5 cards per turn; 3 floors plus pyre room; runs about 30 to 45 minutes (estimate).
  - Balatro (high confidence): 4 hands and 3 discards per round, hand size 8, 5 joker slots, 2 consumable slots; a shop after every blind (2 cards, 2 booster packs, 1 voucher per ante, paid rerolls); interest of $1 per $5 held, capped at $5; runs about 30 to 60 minutes (estimate).
  - Wildfrost (medium confidence): each side has 2 rows of 3 slots; the map is a mostly linear track with small forks between reward nodes; around 6 to 8 battles to the final boss.
  - Cobalt Core (medium confidence): 3 zones, each ending in a boss.
  - Monster Hunt (Hearthstone, April 2018; high confidence): 4 bespoke heroes with unique hero powers, 8 bosses per run, plus a final boss after clearing with all four.

---

## 2. Content counts (launch vs. later versions)

### Takeaway
Successful small-team launches cluster around 150 to 250 cards, roughly 50 to 150 run-modifying passives (relics/artifacts/jokers), and 2 to 5 classes; long-lived mobile titles (Dawncaster, Pirates Outlaws, Night of the Full Moon) then grow to 700 to 1,100+ cards through paid expansions of about 100 to 160 cards each. Slay the Spire entered Early Access with only two of its eventual four characters.

### Cited Findings

**Slay the Spire**
- Early Access 14 Nov 2017 with **two playable characters**, a third planned during Early Access; 1.0 on 23 Jan 2019 — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [SteamDB 1.0 patch notes](https://steamdb.info/patchnotes/3971629); [wiki V1.0 patch](https://slaythespire.wiki.gg/wiki/V1.0_-_Patch)
- More potions and events were added during Early Access — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire)
- Current store listing: "350+ fully implemented cards", "200+ different items", "50+ unique combat encounters", "50+ mysterious events" (the 350+ line was retrieved from a localised version of the Steam page) — [Steam store page](https://store.steampowered.com/app/646570/Slay_the_Spire/)
- Current roster: Ironclad, Silent, Defect, Watcher (4 characters) — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire)
- Character-specific relics: Ironclad 11, Silent 11, Defect 9, Watcher 9 (page revision date unknown) — [Slay the Spire Fandom wiki, Relics](https://slay-the-spire.fandom.com/wiki/Relics)

**Slay the Spire 2 (Early Access, 2026; figures as reported during 2026)**
- 5 playable characters: Ironclad, Silent, Defect (returning, revamped) plus the new Regent and Necrobinder — [PC Gamer, early access features](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-early-access-features); [IGN early access review via AOL](https://www.aol.com/articles/slay-spire-2-early-access-225354239.html)
- "100s of cards and relics" and over 60 potions; the developers say that even in Early Access it has more cards and enemies than the original — [PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-early-access-features)
- Over 250 relics — [Destructoid relic list](https://www.destructoid.com/all-relics-in-slay-the-spire-2-and-their-effects/)
- Early Access planned to last one to two years, adding cards, events, environments and enemies; Major Update 3 (v0.111.1) hit the main branch on 17 Nov [2026] with co-op cards, Neow relics and 89 card changes — [Notebookcheck guide](https://www.notebookcheck.net/Slay-the-Spire-2-gameplay-co-op-and-early-access-guide.1456105.0.html)
- Built in Godot — [Godot showcase](https://godotengine.org/showcase/slay-the-spire-2/)

**Monster Train (launch 21 May 2020 per my recall; counts by source)**
- 5 clans at launch; a sixth came with The Last Divinity DLC — [Steam](https://store.steampowered.com/app/1102190/Monster_Train/); [Gematsu](https://www.gematsu.com/games/monster-train)
- Cards: "over 200" (wiki), "over 220" (MobyGames), "over 280" (Gematsu, later version with added content) — [Monster Train Wiki](https://monster-train.fandom.com/wiki/Monster_Train_Wiki); [MobyGames](https://www.mobygames.com/game/145833); [Gematsu](https://www.gematsu.com/games/monster-train)
- 88 artifacts — [SuperCheats artifacts guide](https://www.supercheats.com/monster-train-walkthrough-guide/artifacts-guide)
- 25 Covenant levels — [TV Tropes](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/MonsterTrain)
- The free "Friends & Foes" update added new champions, bosses, cards and artifacts — [PC Gamer](https://www.pcgamer.com/monster-train-friends-and-foes-update-adds-champions-bosses-artifacts-more/)

**Monster Train 2 (launch 21 May 2025)**
- Launch date and platforms (PS5, Xbox Series, Switch, PC) — [Gematsu](https://www.gematsu.com/2025/04/monster-train-2-launches-may-21)
- 5 new clans at launch; new card types Equipment and Room; 21 Dimensional Challenges — [Game Informer review](https://www.gameinformer.com/review/monster-train-2/engine-ingenuity)
- "More than two hundred new cards" at launch (weak source) — [WatchMojo](https://watchmojo.com/articles/vg-10-things-to-know-before-playing-monster-train-2)
- Post-launch: free "Echoes From the Void" update (Nov 2025) with two new boss encounters, new Dimensional Challenges and 50+ new mutators; paid "Destiny of the Railforged" DLC adds a new clan and a Soul system — [Worthplaying, 22 Oct 2025](https://worthplaying.com/article/2025/10/22/news/148028-monster-train-2-echoes-from-the-void-update-coming-in-november-adds-new-boss-fights-events-artifacts-and-more-trailer); [PC Gamer](https://www.pcgamer.com/au/games/card-games/monster-train-2-destiny-of-the-railforged-details/)
- A community wiki lists 542 cards in the current game (provisional; page date unclear) — [Bloxodes wiki](https://bloxodes.com/wiki/monster-train-2/cards)

**Balatro (1.0, 20 Feb 2024; the first major gameplay update, 1.1, had still not shipped as of Feb 2026)**
- 150 Jokers — [Epic Games Store](https://store.epicgames.com/en-US/p/balatro-f56b77)
- 22 Tarot cards, 11 Planet cards (my recall is 12 including secret planets), 32 Vouchers, 8 difficulties (stakes) — [Steam](https://store.steampowered.com/app/2379780/Balatro/)
- 15 main decks and 20 Challenge decks — [Dot Esports](https://dotesports.com/?p=1156985)
- 15 decks x 8 stakes = 120 completion cells — [saschb2b decks and stakes](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)
- Only eight milder Boss Blinds can appear at ante 1; the rest phase in at higher antes — [TV Tropes, Balatro](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/Balatro)
- Pre-launch demo growth: the demo returned shortly before launch "with nearly 40 new jokers" — [PC Gamer via Yahoo](https://sg.news.yahoo.com/demo-poker-based-roguelike-balatro-180022160.html)
- The 1.1 gameplay update is indefinitely delayed but still in development (report of 23 Feb 2026) — [Automaton](https://automaton-media.com/articles/newsjp/20260223-423361/)

**Wildfrost (2023; mobile later)**
- "Over 160 cards" (App Store listing, likely current count) — [App Store](https://apps.apple.com/mx/app/wildfrost/id6462882621?l=en-GB)
- 3 tribes — [Wildfrost Wiki](https://wildfrostwiki.com/Shademancers)
- 22 companions before the larger content update — [Gameranx guide](https://gameranx.com/features/id/462647/article/wildfrost-the-best-companion-cards-guide/)
- One post-launch content update added 13 companions, 1 pet, 12 charms, 4 sun bells and 13 enemies across 4 new battles (the search summary called it "Friends & Foes"; I could not confirm the update's name) — [SteamDB patch notes](https://steamdb.info/patchnotes/14587368)

**Cobalt Core (2023)**
- 8 characters, 5 ships — [PC Gamer review](https://pcgamer.com/cobalt-core-review); [TurnBasedLovers](https://turnbasedlovers.com/review/cobalt-core-review)
- Character mods are built as "a full 21-card deck" plus 5 to 7 artifacts, which mirrors the base game's per-character scope — [Nexus Mods, Cobalt Core characters](https://www.nexusmods.com/cobaltcore/mods/categories/5/)

**Dawncaster (mobile-first, 2021 onward)**
- Card count over time by listing: 300+ (itch.io, early), 600+ (MobyGames), 900+ (App Store), 1,100+ and 100+ challenges (Steam listing, newest) — [itch.io](https://wanderlostinteractive.itch.io/dawncaster-deckbuilding-rpg); [MobyGames](https://www.mobygames.com/game/200946/dawncaster-deckbuilding-rpg/); [App Store](https://apps.apple.com/us/app/id1555459868); [Steam](https://store.steampowered.com/app/3966890)
- 7 classes — [App Store](https://apps.apple.com/us/app/id1555459868)
- Paid expansions (Tribes of Twilight, Masks of Misery, Siege of Shadows, Infernal Invasions, Death of Divinity, Synthesis); the Synthesis expansion alone adds 160+ cards — [Steam](https://store.steampowered.com/app/3966890)
- Premium model: USD 4.99 base, expansions as in-app purchases, "no microtransactions" — [App Store](https://apps.apple.com/us/app/id1555459868)

**Night of the Full Moon (mobile-first; developer Soulgame)**
- 9 classes: 4 in the base game, 5 behind DLC (Magician, Apothecary, Soul Hunter, Mechanic, Spirit Caller) — [TV Tropes](https://tvtropes.org/pmwiki/pmwiki.php/VideoGame/NightOfTheFullMoon)
- Each class DLC adds about 80 to 110 cards: Soul Hunter 100+, Werewolf 80+, Memory in the Mirror 110, Gear of Fate nearly 100 — Steam DLC pages: [1130750](https://store.steampowered.com/app/1130750), [1130770](https://store.steampowered.com/app/1130770), [1420870](https://store.steampowered.com/app/1420870), [2595680](https://store.steampowered.com/app/2595680)

**Pirates Outlaws (mobile-first, Fabled Game Studio)**
- Current: 16 heroes, 700+ cards, 200+ relics (Epic says 230), 150+ enemies ("outlaws"), 60+ bosses, 7 chapters — [Gematsu](https://www.gematsu.com/games/pirates-outlaws); [Epic Games Store](https://store.epicgames.com/p/pirates-outlaws-a8cc60)
- Pirates Outlaws 2 Early Access build: 250+ cards, 80+ relics, 9 bosses; 1.0 target of about 700 cards, about 180 relics, 6 heroes with 15+ classes. The developer says "playability" is about 90% done while content is near 30% — [Steam, Pirates Outlaws 2](https://store.steampowered.com/app/3025160)

**Hearthstone Dungeon Run (Dec 2017)**
- 48 bosses, 8 per run; 10-card starting decks; passive and playable treasures — [HearthPwn](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run); [Blizzard](https://hearthstone.blizzard.com/en-us/news/21183937/hearthside-chat-with-dave-kosak-dungeon-runs)

### Inferences
- Summary table (cited figures only; "?" = not sourced this session):

| Game | Classes at first release | Cards | Passives | Bosses | Later growth |
|---|---|---|---|---|---|
| Slay the Spire | 2 (EA, Nov 2017) | ? at EA; 350+ now | 200+ items now | ? | 4 characters by 2020 |
| Monster Train | 5 clans | 200 to 220 | 88 artifacts | ? | 6 clans, 280+ cards |
| Balatro | 15 decks | n/a (standard playing cards; 22 tarot, 11+ planet) | 150 jokers, 32 vouchers | ? | 1.1 update delayed |
| Wildfrost | 3 tribes | about 160 | charms | ? | +13 companions, +12 charms |
| Cobalt Core | 8 characters | about 21 per character (inferred from mod conventions) | 5 to 7 per character (same caveat) | 1 per zone | n/a |
| Pirates Outlaws 2 (EA) | ? | 250+ | 80+ relics | 9 | target 700 / 180 |
| Dungeon Run | 9 (existing HS classes) | reused HS collection | treasures | 48 | follow-up modes |
| Dawncaster | 7 | 300+ early | ? | ? | 1,100+ via expansions |

- Expansion unit size is consistent across mobile titles: one new class or expansion is about 80 to 160 cards (Night of the Full Moon DLCs, Dawncaster Synthesis). This is a useful planning unit for post-launch content.
- Pirates Outlaws 2's own statement (systems about 90% done, content about 30%) shows that Early Access at roughly a third of planned content (250 of 700 cards) is an accepted practice in this niche.

### Gaps
- **Exact per-character card counts, relic/potion/event/enemy totals for StS** could not be confirmed (wiki pages unreachable).
- **StS Early Access launch card and relic counts**: not found.
- **Vault of the Void, Roguebook, Hearthstone treasure counts, Dawncaster launch state, Night of the Full Moon base card count, Wildfrost boss counts**: not searched or not found.
- **Unverified recall (not checked this session):**
  - StS final (high confidence): 75 cards per character (for the Ironclad: 3 basic + 20 common + 36 uncommon + 16 rare), roughly 35 to 40 colourless cards, 14 curses; about 180 relics; 42 potions; about 50 events; 9 act bosses (3 per act, one drawn per run) plus the Act 4 Heart; 9 elites (3 per act) plus the Act 4 pair; 20 Ascension levels per character. The Defect joined in spring 2018 (Early Access), the Watcher in January 2020 (v2.0); iOS June 2020, Android February 2021.
  - StS 2 Early Access launched in March 2026 (medium confidence on the exact day).
  - Balatro (high confidence): 12 planet cards, 18 spectral cards, 28 boss blinds (23 regular + 5 ante-8 "showdown" blinds); about 105 jokers available at the start and 45 behind unlock conditions; mobile release 26 Sept 2024 at USD 9.99 plus Apple Arcade.
  - Monster Train (high confidence): each clan has about 40 to 50 cards, 2 champions (after updates) with 3 upgrade paths each; clan levels 1 to 10 unlock cards.
  - Cobalt Core (medium confidence): 21 cards per character as 9 common / 7 uncommon / 5 rare.
  - Vault of the Void (low to medium confidence): 4 classes at 1.0 (Oct 2022), store page claims in the region of 440+ cards, 320+ artifacts, 90+ monsters.
  - Night of the Full Moon is published by Giant Network (medium confidence; not confirmed by search).

---

## 3. How much content is "enough"? Breadth vs depth, and a minimum viable content set

### Takeaway
Reference games launched (or entered Early Access) with far less than their current totals: two characters for Slay the Spire, about a third of planned cards for Pirates Outlaws 2. Replayability came from combinatorics (class pairs, deck x stake grids, a boss pool 6 times the per-run count) and from each piece having a distinct role, while players still punished Mega Crit's attempt to shrink the card pool in the sequel.

### Cited Findings
- StS launched into Early Access with two characters after about two and a half years of development, and added the third character, more potions and more events during the 14 months of Early Access — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [GDC news on the 2019 talk](https://gdconf.com/news/learn-slay-spires-successful-metrics-driven-approach-game-balancing-gdc-2019)
- Mega Crit's stated balance goal (as summarised in secondary coverage of the GDC 2019 talk): give each card, relic, event and monster a **distinct role** instead of making all options equally powerful, and limit effects that are both too strong and too easy to assemble — [summary of "Metrics Driven Design and Balance"](https://summ-www.pages.dev/en-GB/summary/slay-the-spire-metrics-driven-design); [Game Developer write-up](https://gamedeveloper.com/design/how-i-slay-the-spire-i-s-devs-use-data-to-balance-their-roguelike-deck-builder)
- StS 2: an early idea was to **reduce** the card pool, "but players hated it: 'We need new stuff!'" — [PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-dev-says-an-early-idea-was-to-actually-reduce-the-card-pool-but-players-hated-it-we-need-new-stuff/)
- StS 2: "hundreds" of card ideas were cut during development in an "incredibly destructive process" ("it's kind of like you're a butcher") — [PC Gamer](https://www.pcgamer.com/au/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process/)
- Press critique of StS 2 Early Access: three of five characters and many of their cards are essentially recycled from the first game, i.e. reviewers count *new* content (the search tool did not say which review; candidates listed) — [PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-early-access-features); [Dawn first impressions](https://www.dawn.com/news/2004704); [GamesRadar review](https://www.gamesradar.com/slay-the-spire-2-review/)
- Dungeon Run: 48 bosses for 8 slots per run (pool = 6x per-run exposure) — [HearthPwn](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run)
- Monster Train multiplies variety by pairing clans (5 clans, primary + allied) and by boss modifiers — [Steam](https://store.steampowered.com/app/1102190/Monster_Train/); [PC Gamer](https://www.pcgamer.com/monster-train-is-a-deckbuilder-that-tries-to-do-it-all-and-actually-pulls-it-off)
- Balatro's starting decks "change the rules of a run rather than just adding power"; 15 decks x 8 stakes = 120 completion goals from a single content pool — [saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)
- Balatro's public demo grew by nearly 40 jokers before the 150-joker launch — [PC Gamer via Yahoo](https://sg.news.yahoo.com/demo-poker-based-roguelike-balatro-180022160.html)
- Pirates Outlaws 2 Early Access: 250+ cards / 80+ relics / 9 bosses with content "approaching 30%" of plan — [Steam](https://store.steampowered.com/app/3025160)
- More is not automatically better: a retrospective calls Hearthstone's Dalaran Heist "somewhat unnecessarily bloated", and says Rumble Run had high nominal replayability but limited depth — [Hearthstone Top Decks, Dalaran Heist retrospective](https://www.hearthstonetopdecks.com/from-dungeons-to-duels-and-beyond-revisiting-the-dalaran-heist/); [Rumble Run retrospective](https://www.hearthstonetopdecks.com/from-dungeons-to-duels-and-beyond-revisiting-rumble-run/)
- Mark Cooke (Shiny Shoe) explained why Monster Train needed a sequel instead of more DLC (article not read; relevant to content-ceiling arguments) — [Gamepressure](https://www.gamepressure.com/newsroom/shiny-shoe-ceo-mark-cooke-explains-why-monster-train-needed-a-seq/zd8975)

### Inferences
- **Pool-to-run ratio.** The cited games expose a fraction of the pool per run: Dungeon Run shows 8 of 48 bosses (1/6). A workable rule of thumb (my estimate): each content category should be 3 to 6 times what a single run shows, so that two consecutive runs feel different. For bosses in an 8-fight gauntlet with 3 boss slots that means 9 to 18 boss designs.
- **Depth beats breadth for cards; breadth matters for run-shapers.** The Giovannetti "distinct role" goal and the Dalaran Heist "bloat" critique point the same way: fewer cards that each change decisions, plus a larger set of cheap-to-produce run modifiers (relics, boss modifiers, starting-deck variants, stakes).
- **Estimated minimum viable content sets for a Hearthstone-combat roguelite (estimates, anchored on the cited launch scopes):**
  - *Prototype / internal demo:* 1 class, 40 to 60 cards (about 60% minions), 15 to 20 relics, 1 act of 5 to 6 fights, 8 to 10 enemy encounters, 1 to 2 bosses. Anchor: Dungeon Run's 10-card starter and Cobalt Core's 21 cards per character show small per-class pools work.
  - *Public demo / soft launch:* 2 classes with 50 to 75 class cards each plus 20 to 30 neutral cards (150 to 180 total, the Wildfrost range), 40 to 60 relics, 8 to 10 fights per run, 25 to 35 enemy encounters, 6 to 9 bosses, 15 to 25 events, 5 to 10 difficulty levels. Anchors: StS Early Access with 2 characters; Wildfrost at about 160 cards; Pirates Outlaws 2 EA at 250 cards / 80 relics / 9 bosses.
  - *1.0:* 3 to 4 classes, 250 to 350 cards, 90 to 150 relics, 15 to 20 difficulty levels. Anchors: Monster Train at 200 to 220 cards / 88 artifacts / 25 Covenant levels; StS at 350+ cards.
  - *Live cadence:* one class or expansion of 80 to 160 cards at a time (Night of the Full Moon, Dawncaster).
- **A minion game needs enemy content twice.** In StS an "enemy" is a health bar plus an intent script. In a Hearthstone-style game the enemy side also needs minions (stats, art, keywords). Enemy minions can reuse the player card pool (Dungeon Run did), which roughly halves art cost; plan for it from the start.

### Gaps
- No designer postmortem with explicit numbers on "cards seen per run vs total pool" was retrieved; the 3x to 6x ratio above is my estimate.
- The Game Developer and GDC Vault materials could not be opened, so the "distinct role" wording is from secondary summaries.
- **Unverified recall:** in StS a player is offered roughly 75 to 90 class cards per run (25 to 30 rewards of 3) from a 75-card class pool, and ends with a 25 to 35 card deck, so most of the pool is seen every run and variety comes from *which subset is offered when*, plus relics. (Derived from recalled numbers; medium confidence.)

---

## 4. Design principles the best games follow

### Takeaway
The genre's shared rules are: show the player what the enemy will do, start with a tiny weak deck, give one meaningful pick-of-three after every fight, let passives (relics/jokers/treasures) bend the rules, and wrap everything in a stacked difficulty ladder. Balance is tuned to role diversity and measured with pick rates and win rates, and average win rates are low by design (about 9% of all StS runs were wins; about 25% in StS 2).

### Cited Findings

**Visible enemy intent**
- StS first used a "next move" system for telegraphing enemies; feedback from playtesters led the team to scrap it for something friendlier to Twitch viewers, which produced the intent icons. A summary of the developer's account says revealing enemy intent is what made the game come together — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [talk summary](https://lilys.ai/notes/1046045)

**Small starting deck, growth by choice**
- StS: 10- or 12-card starters — [wiki, Mechanics](https://slaythespire.wiki.gg/wiki/Mechanics). Dungeon Run: 10 cards — [Blizzard](https://hearthstone.blizzard.com/en-us/news/21183937/hearthside-chat-with-dave-kosak-dungeon-runs)
- StS events can add, transform and remove cards — [ModDB, Cards of the Spire](https://www.moddb.com/games/slay-the-spire/news/cards-of-the-spire)

**Passives as run-defining rule changers**
- Balatro: 150 jokers but only 5 slots, with multiplicative stacking as the core scaling engine — [saschb2b Balatro notes](https://saschb2b.github.io/game-mechanics/games/balatro/); [Epic](https://store.epicgames.com/en-US/p/balatro-f56b77)
- Dungeon Run: passive and playable treasures — [HearthPwn](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run)
- Cobalt Core: artifacts affect the whole ship or boost one crew member's cards — [Wikipedia, Cobalt Core](https://en.wikipedia.org/wiki/Cobalt_Core)
- Balatro's starting decks are persistent rule modifications, not power boosts — [saschb2b decks and stakes](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)

**Risk/reward nodes and map guardrails**
- StS map rules: elites are a minority node type (8%, 16% at Ascension 1+), there are guaranteed treasure and rest floors, and no elites in the first floors (exact floors disputed, see section 1) — [Kosgames](https://kosgames.com/slay-the-spire-map-generation-guide-26769/); [saschb2b](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/map-and-nodes)
- StS "?" rooms use rising per-type probabilities (a pity system) — [r/slaythespire mirror](https://lr.eu.psf.lt/r/slaythespire/comments/7w51qz/almost_everything_about_question_mark_nodes)
- Balatro restricts ante 1 to eight milder boss blinds — [TV Tropes](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/Balatro)
- Balatro lets players skip Small and Big Blinds for a reward but never the boss, an explicit risk/reward lever — [Wikipedia](https://en.wikipedia.org/wiki/Balatro)
- Dungeon Run's main balance lever: a boss that proves too hard is moved later in the run. Kosak: "It turns out Dungeon Run wasn't that hard to balance" — [GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs)

**Randomness and seeds**
- A widely read analysis asks "Is every game of Slay the Spire winnable?" (existence confirmed; conclusion not retrieved) — [ForgottenArbiter blog](https://forgottenarbiter.github.io/Is-Every-Seed-Winnable)
- StS's seeded RNG produces correlated outcomes that the community documented and modded around; the issue resurfaced for StS 2 — [PCGamesN on correlated RNG](https://www.pcgamesn.com/slay-the-spire-2/correlated-rng); [RngFix mod](https://github.com/nferris165/RngFix)

**Win rates and difficulty ladders**
- Reported from a Mega Crit StS 2 update (via a news site; original not confirmed): StS 2 overall win rate about **25%**; original StS overall win rate **9%**; StS 2 Ascension 10 about 17% versus about 3% for Ascension 20 in the original — [GameGeeker, on the May 2026 "Neow's News" update](https://gamegeeker.com/fr/news/slay-the-spire-2-may-neows-news-update?market=FR)
- The very best StS players average near 50% at Ascension 20 — [TheGamer A20 guide](https://www.thegamer.com/slay-the-spire-a20-tips-help/)
- Ladders: StS Ascension tops out at level 20 — [TheGamer A20 guide](https://www.thegamer.com/slay-the-spire-a20-tips-help/); Monster Train Covenant 25 — [TV Tropes](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/MonsterTrain); Balatro's 8 stakes add cumulative restrictions and each win unlocks the next stake for that deck — [saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)

**Metrics as a design principle**
- Mega Crit tracked every tester run with a home-made analytics tool on Heroku, because the team could not realistically balance that many cards by hand with its headcount — [GDC news](https://gdconf.com/news/learn-slay-spires-successful-metrics-driven-approach-game-balancing-gdc-2019); [Game Developer](https://gamedeveloper.com/design/how-i-slay-the-spire-i-s-devs-use-data-to-balance-their-roguelike-deck-builder)
- Shiny Shoe: "Monster Train is packed with analytics about gameplay... internal dashboards with all sorts of graphs and tables telling us things like card pick rates, win rates with certain monster clan combinations" (Mark Cooke) — [Film Stories preview](https://filmstories.co.uk/gaming/monster-train-literally-a-train-full-of-monsters/)

### Inferences
- **Intent is harder in a minion game.** StS shows one icon per enemy. A Hearthstone-style opponent with a hidden hand and free target choice is not "intent-visible". Options that preserve the principle: enemy minions with fixed, displayed behaviours (Monster Train, Wildfrost counters), a visible enemy hand or "next play" preview, or deterministic targeting rules (attack leftmost, attack lowest health).
- **Win-rate target.** The cited figures suggest base difficulty where a learning player wins roughly 10% to 25% of runs, with a ladder that takes experts back down to about 50% at the top. The move from 9% (StS) to 25% (StS 2) is a signal that the genre leader moved toward a friendlier base difficulty; on mobile, erring toward the friendlier end is reasonable.
- **Guardrails are cheap and standard:** restricted early enemy pools, guaranteed heal/treasure nodes, pity counters on rare rewards, and "move the hard boss later".
- **Synergy archetypes per class:** not sourced this session. From recall, StS characters support about 4 to 6 recognisable archetypes each within 75 cards (for the Ironclad: strength, block/Barricade, exhaust, self-damage, status), i.e. roughly 12 to 18 cards touching each archetype with overlap. Treat as an estimate.

### Gaps
- No source retrieved for: rarity distributions, gold economy numbers, archetype counts per class, the input vs output randomness framing, or explicit developer statements on win-rate targets.
- **Unverified recall:**
  - "Input randomness" (random things happen *before* the player decides: card offers, draws, map) versus "output randomness" (random results *after* the decision: hit chances) was popularised by Game Maker's Toolkit's video "The Two Types of Random in Game Design" (2020), drawing on the Ludology podcast. High confidence on the concept; verify the citation.
  - StS has seeded runs, a Daily Climb with shared seed and modifiers, and a custom mode (high confidence).
  - StS rarity odds (60/37/3 normal, 50/40/10 elite) include a pity offset that raises the rare chance each time commons are offered (high confidence).
  - The ForgottenArbiter article concluded that a randomly chosen seed could be won with heavy save-scumming, i.e. most seeds are theoretically winnable with perfect information (medium confidence).

---

## 5. Hearthstone-style combat (mana ramp, minions, board, hero) in a single-player roguelite

### Takeaway
Blizzard's own modes show the pattern and its limits: Dungeon Run worked because fights were fast, the deck was tiny and bosses cheated with rule-breaking powers instead of smart AI, while its successors drew criticism for randomness, runaway power and added complexity that a weak AI could not exploit. Monster Train and Wildfrost avoided the AI problem entirely by replacing the symmetric opponent with scripted, fully visible enemy units.

### Cited Findings

**Hearthstone's PvE roguelite line (2017 to 2024)**
- Dungeon Run design goal: a fun, replayable mode; its teaching value for the main game was a welcome side effect (Peter Whalen) — [GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs)
- Balancing was done mostly by boss ordering: too-hard bosses move later (Dave Kosak) — [GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs)
- Fast fights make losing acceptable (Kosak) — [GamesRadar](https://www.gamesradar.com/in-hearthstones-kobolds-catacombs-dungeon-runs-play-so-fast-it-doesnt-feel-bad-to-lose-says-blizzard)
- The mode had achievements during development, later removed — [Gamereactor](https://msn.gamereactor.eu/hearthstones-dungeon-run-mode-originally-had-achievements/)
- An early idea of unlocking hero powers "wasn't quite working" for Dungeon Run and was used later in The Dalaran Heist (attributed to designer Alec Dawson in the search summary) — [Destructoid interview](https://www.destructoid.com/hearthstone-designer-and-destructoid-talk-adventures-how-theyve-evolved-in-the-four-years-since-launch/)
- Some Dungeon Run bosses were seen as unfair enough to be "ranked by their bullshit" — [PC Gamer](https://www.pcgamer.com/hearthstone-dungeon-run-bosses-ranked-by-their-bullshit)
- **Rumble Run (Dec 2018)** was criticised at launch as too punishing and too random, and was patched in January 2019 to bring difficulty closer to Monster Hunt. A retrospective says its aim of huge, overpowered combat was hard to balance and that the format limited depth — [Blizzard Watch, 14 Jan 2019](https://blizzardwatch.com/2019/01/14/balance-changes-hearthstones-single-player-rumble-run-means-may-time-give-try/); [Hearthstone Top Decks retrospective](https://www.hearthstonetopdecks.com/from-dungeons-to-duels-and-beyond-revisiting-rumble-run/)
- **The Dalaran Heist (May 2019)**: five chapters with their own rules, Normal and Heroic modes; Blizzard's creative director said the team learned a lot from Rumble Run (attribution per search summary; most likely the GamesRadar piece); GamesRadar called it Hearthstone's "best single-player roguelike yet" — [GamesRadar](https://www.gamesradar.com/hearthstone-the-dalaran-heist); [Blizzard patch post, 14 May 2019](https://hearthstone.blizzard.com/en-us/blog/22933721/)
- Criticism of Dalaran Heist: bloated, and "complexity has limits when the AI opponent is weak"; some players objected to paying per chapter — [Hearthstone Top Decks retrospective](https://www.hearthstonetopdecks.com/from-dungeons-to-duels-and-beyond-revisiting-the-dalaran-heist/); [Blizzard forums](https://us.forums.blizzard.com/en/hearthstone/t/dalaran-heist-is-a-huge-let-down/8300)
- Forum thread arguing the later PvE modes "show a glaring flaw" (not read in full) — [Blizzard forums](https://us.forums.blizzard.com/en/hearthstone/t/latest-pve-modes-show-a-glaring-flaw/455)
- Tombs of Terror (Sept 2019) design write-up exists — [GamesBeat](https://gamesbeat.com/how-hearthstones-team-made-tomb-of-terrors-a-fun-and-distinct-solo-mode/)
- **Duels** (the PvP mode with Dungeon Run-style deckbuilding) was shut down; client removal in April 2024. Blizzard's stated reason was moving resources to Traditional Hearthstone and Battlegrounds. Community speculation blamed the cost of balancing every new card against treasures and weak monetisation; Blizzard did not confirm this — [Blizzard, "Duels Runs Coming to an End"](https://hearthstone.blizzard.com/en-us/news/24033780/duels-runs-coming-to-an-end); [Pocket Tactics](https://www.pockettactics.com/hearthstone/discontinuing-duels); [Blizzard forums](https://us.forums.blizzard.com/en/hearthstone/t/why-did-we-remove-duels/129324)
- Hearthstone's original design lessons included "Iterate fast" (Eric Dodds, GDC 2014) — [Game Developer](https://gamedeveloper.com/design/-iterate-fast-and-other-design-lessons-learned-from-i-hearthstone-i-)

**Monster Train: units on a board without a symmetric opponent**
- The concept came from a company-wide game jam in September 2018. The first version was set in a castle, ran in real time and had the player protecting treasure. "Multiple floors" survived; real-time progression did not — [Digitally Downloaded developer Q&A, Feb 2020](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html)
- Monster Train 2 added Equipment and Room card types to deepen the unit/board layer — [Game Informer](https://www.gameinformer.com/review/monster-train-2/engine-ingenuity)

**Wildfrost: counters instead of mana**
- Companions and charms: charms attach to companions to modify them; three tribes with different play patterns; bosses with phases — [Steam](https://store.steampowered.com/app/1811990/Wildfrost); [Softpedia review](https://www.softpedia.com/reviews/games/pc/wildfrost-review-537186.shtml)
- A designer's long critique of Wildfrost exists (not read) — [Problem Machine on Patreon](https://www.patreon.com/ProblemMachine/posts/wildfrost-82415178)

**Legends of Runeterra: Path of Champions** (mana + board, mobile): Riot kept the "back and forth gameplay" of the PvP game; PvE-only cards let the team "break a lot of rules we normally have for card design"; "linear strategies are harder to design around" (example: Pyke's lurk deck) — [Prima Games interview with Shawn Main](https://primagames.com/gaming/legends-of-runeterra-path-of-champions-interview). More in section 6.

### Inferences
- **Enemy AI: cheat, don't think.** Blizzard never fielded a strong AI; it gave bosses unfair hero powers, stacked decks and health, and tuned by ordering. The Dalaran Heist critique is the warning: mechanics that only matter against a competent opponent are wasted. Design enemy "decks" as scripts with visible rules (Monster Train waves, Wildfrost counters) and spend complexity on the player's side.
- **Mana ramp from 1 to 10 resets every fight**, so every fight replays the low-agency early turns. Known mitigations in the reference games: tiny decks and low starting health so fights end by about turn 6 to 8 (Dungeon Run), starting-mana and cost-reduction relics (Path of Champions, Hearthstone treasures; recall), or dropping the ramp for flat energy (Monster Train, StS). A twist that makes turns 1 to 3 interesting would directly address the format's weakest point and is a natural place for the game's unique hook.
- **Snowballing.** Persistent boards mean the side that gets ahead stays ahead; passive treasures multiply that. Rumble Run's "huge, overpowered combat" was hard to balance. Counterweights: enemy power spikes on a visible timer, board limits, sweepers on bosses, and health that carries between fights (StS, Path of Champions) so a won fight can still cost something. Note (from recall, unverified) that Dungeon Run restored full health each fight, which made every fight binary.
- **Fight length budget.** If a mobile session target is 20 to 30 minutes per run and a fight takes 3 to 4 minutes, a run supports about 6 to 8 fights. That matches Dungeon Run's 8.
- **Phone readability.** Hearthstone's 7 minions per side and 10-card hand are near the limit of a phone screen. Wildfrost uses a small fixed grid. A board of 4 to 5 slots per side and a hand of 4 to 6 keeps cards legible (my estimate, consistent with the recalled Marvel Snap and Wildfrost layouts).
- **Stats vs scaling.** In StS the player scales by engine (strength, relics) while enemy health scales by act. In a minion game both sides have stats on cards, so buff relics apply to many bodies at once and compound. Budget passives as additive and local ("your first minion each turn") rather than global and multiplicative unless the enemy curve is built for it.

### Gaps
- **Not searched (budget):** Roguebook, Gordian Quest, Gwent: Rogue Mage, Marvel Snap, Shadowverse and other CCG solo modes; Hearthstone Mercenaries; any primary source on Dungeon Run AI.
- No GDC talk by Whalen or Kosak on Dungeon Run was found; the material is interviews.
- **Unverified recall:**
  - Dungeon Run restored the player to full health each fight, with max health growing 15 to 50 across the run; bosses relied on asymmetric hero powers and pre-built decks; passive treasures such as "+1/+1 to all your minions" or "your minions have stealth" regularly produced broken runs, which was part of the appeal (high confidence).
  - Monster Hunt (April 2018) added bespoke heroes and hero powers; Rumble Run (Dec 2018) locked the class via an opening shrine choice and was the least played; Dalaran Heist (May 2019) sold chapters for 700 gold each or USD 19.99 and added "tavern" rest stops where the deck could be edited; Tombs of Terror (Sept 2019) added bosses whose health persisted across runs. After that Blizzard stopped making roguelike solo modes; Duels ran Oct 2020 to April 2024; Mercenaries launched Oct 2021 and stopped receiving content in 2023 (medium to high confidence).
  - Roguebook (Abrakam with Richard Garfield, June 2021): two heroes with front/back positioning, a hex map revealed with ink, and talents that reward a *larger* deck, deliberately inverting deck-thinning (high confidence).
  - Gwent: Rogue Mage (CD Projekt Red, July 2022): paid single-player roguelike spin-off of a CCG, mixed reception (medium confidence).
  - Marvel Snap: 12-card decks, 6 turns, energy 1 to 6, 3 locations of 4 slots, about 3-minute matches, designed for phones by ex-Hearthstone leads (high confidence). It shows a mana ramp can be kept while cutting the curve to 6 turns.
  - Wildfrost launched (April 2023) to mixed Steam reviews over difficulty and randomness, and the team patched within weeks; mobile release April 2024 (medium to high confidence).

---

## 6. The Path of Champions (Legends of Runeterra): the closest mobile analogue

### Takeaway
Path of Champions grew out of experimental "Labs" into the most-played part of Legends of Runeterra, and in January 2024 Riot cut the team and refocused the whole game on it because the PvP card game was not paying for itself. Its structure is short roguelite adventures per champion wrapped in heavy permanent progression (star levels, champion levels, relics, a shard/stardust economy), which is where both its retention and its grind criticism come from.

### Cited Findings
- **Origins.** Built on "a mountain of work inside Labs", particularly Lab of Legends and The Saltwater Scourge, which tested "what parts of the game were immutable and what parts we could adapt" (Shawn Main, principal designer) — [Prima Games interview](https://primagames.com/gaming/legends-of-runeterra-path-of-champions-interview)
- **Design aims.** Keep the back-and-forth of the core game; make "mastermind moments" reachable for all players; tell a more linear, complete story; let players "jump into the game mode without a financial barrier" — [Prima Games](https://primagames.com/gaming/legends-of-runeterra-path-of-champions-interview); [Inven Global](https://www.invenglobal.com/legendsofruneterra/articles/15620/riot-games-expands-universe-with-path-of-champions-roguelike-game-mode)
- **PvE card freedom.** Because PvE cards do not touch PvP, the team could "break a lot of rules we normally have for card design"; linear strategies (Pyke's lurkers) are harder to design around — [Prima Games](https://primagames.com/gaming/legends-of-runeterra-path-of-champions-interview)
- **Structure.** Each champion has a Champion Campaign of several adventures; World Adventures span the regions; finishing adventures gives tailored rewards and unlocks further adventures — [Riot Support guide](https://support.riotgames.com/en-us/legends-of-runeterra/gameplay/guide-to-the-path-of-champions)
- **Path of Champions 2.0** (launched 25 May [2022] with a progression reset) tied each champion's adventures to Champion Star Levels — [Dot Esports](https://dotesports.com/?p=593671); [Mobalytics 2.0 guide](https://mobalytics.gg/blog/lor/lor-path-of-champions-2-0-tips-tricks/)
- **Progression layers.**
  - Star Levels: unlocked with Champion Fragments that drop from adventures and chests; each star adds or strengthens a Star Power that applies in every adventure. Guides advise building the deck around Star Powers first. Guides from 2022 describe three star levels — [Mobalytics](https://mobalytics.gg/blog/lor/lor-path-of-champions-2-0-tips-tricks/); [Red Bull beginner guide](https://redbull.com/ca-en/legends-of-runeterra-the-path-of-champions-beginner-guide)
  - Champion Level: XP from winning battles; grants permanent rank-up rewards such as Relics — [Mobalytics](https://mobalytics.gg/blog/lor/lor-path-of-champions-2-0-tips-tricks/)
  - Legend Level: account-wide; 2.0 moved many perks from per-champion XP to Legend Level, which one player said "cuts sooo much grind" — [Mastering Runeterra](https://masteringruneterra.com/lor-path-of-champions-tips-and-tricks/)
  - Relics: feature unlocks at Legend Level 5; relics come from "reliquaries" earned through adventures and missions; Common and Rare relics are shared across the roster — [Riot Support, Relics](https://support.riotgames.com/ro-ro/legends-of-runeterra/gameplay/relics-the-path-of-champions)
  - Currency loop: duplicate relics pay Stardust; excess champion fragments convert to Stardust at 1:10, spent in the Emporium; vault rarity sets fragment amounts — [LoL Wiki, LoR Progression](https://wiki.leagueoflegends.com/en-us/LoR:Progression)
- **Roguelite friction.** A player critique at launch: failing a run wipes mission progress, and "roguelites walk on a very tight rope when it comes to translating progress"; the same writer credits the format with softening the learning curve for casual players — [Riwan, Path of Champions wishlist](https://riwan.substack.com/p/lor-tpoc-wishlist-220524?s=w)
- **Engagement vs investment.** Riot said players were "consistently spending more time in The Path of Champions than all other game modes combined", yet at one point (date not captured; my recall is mid-2022, shortly after 2.0) de-prioritised it because expanding it would "require significant investment", choosing to serve PvP players first — [Mastering Runeterra](https://masteringruneterra.com/lor-path-of-champions-tips-and-tricks/)
- **The 2024 pivot.** On 23 Jan 2024 Riot laid off about 530 people (11%). CEO Dylan Jadeja said Legends of Runeterra had been funded by other Riot titles and that this was "not a viable option" any longer. The LoR team was reduced and refocused on The Path of Champions, with little or no further investment in other modes — [Riot Games, 2024 Player Update](https://www.riotgames.com/en/news/2024-player-update); [Dot Esports](https://dotesports.com/lor/news/legends-of-runeterra-to-be-drastically-scaled-back-due-to-financial-shortcomings); [PC Gamer](https://pcgamer.com/riot-games-layoffs-2024)
- **Tooling.** Riot published engineering write-ups on designer tools for LoR (relevant to data-driven card pipelines; not read) — [Riot Technology blog](https://technology.riotgames.com/node/118)
- A third-party companion platform (Mobalytics) sunset its LoR product, an indicator of a shrinking ecosystem (post not read; date not captured) — [Mobalytics](https://mobalytics.gg/blog/sunsetting-our-lor-platform/)

### Inferences
- **Lessons to take.** (1) A mana-and-board CCG *does* work as a mobile roguelite and can out-engage PvP. (2) The hero-centric frame (pick a champion with a signature power, then draft around it) solves the "what is my deck about?" problem that Dungeon Run solved with card buckets. (3) PvE frees the designer to print "broken" cards, which is where the fun is.
- **Lessons to avoid.** (1) The free-to-play wrapper pushed Riot toward stacked permanent power (stars, levels, relics), which turns difficulty into a stat check and invites grind complaints; a premium or lightly monetised game can keep runs self-contained. (2) Even with League of Legends IP and a finished card engine, a PvP CCG could not fund itself; the PvE mode was the part worth keeping. A small studio should not plan PvP at all.
- **Riot's own hesitation** ("significant investment to expand") is a content-cost warning: each champion needs a bespoke deck, powers and adventures. Budget content per hero as the main cost driver.

### Gaps
- **Monetisation specifics** (bundle prices, battle pass, paid relics, premium currencies) and **current revenue/sustainability** were not found.
- **Current state in 2025 to 2026** (reception, cadence, whether the pivot made the game sustainable): no source retrieved; the one targeted search returned unrelated results.
- No official Riot design blog on Path of Champions was found; Shawn Main's interview is the best primary voice.
- **Unverified recall:**
  - Launched 10 Nov 2021 alongside the Arcane event (medium to high confidence).
  - In-run structure: a node map per adventure with combat encounters, mini-bosses and a boss, shops (spend run gold on cards, items and powers), healers, power picks, champion/card drafts with attached items, and events; Nexus health persists between fights with limited revives; adventures range from about 10 minutes to 45+ minutes and carry star difficulty ratings (medium confidence).
  - LoR mana rules: +1 mana per round to a cap of 10, with up to 3 unspent mana banked as spell mana; the attack token alternates between players (high confidence).
  - From 2024 Riot extended star levels to 6 via "Constellations", added monthly challenges and "nightmare" modifiers, and monetised through champion and relic bundles, event passes and star-upgrade currencies (medium confidence; verify).
  - Riot staff stated in 2025 that LoR had become sustainable after the pivot (low confidence; verify before using).

---

## 7. Unique hooks ("game changers"): how successful titles differentiated

### Takeaway
Each breakout title replaced or reframed one core element of the StS template with something a viewer already understands (poker hands, a multi-floor tower defence, a ship dodging shots) and that is visible in a single screenshot. In the two best-documented cases the hook was found by play, not planned: Balatro began as a card-game recreation with no jokers, and Monster Train's floors survived a game jam while its real-time idea was cut.

### Cited Findings
- **Slay the Spire (the template):** the founding goal around 2015 was to combine roguelikes with deck-building games such as Dominion; Netrunner was a further influence — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [PC Gamer interview](https://pcgamer.com/slay-the-spire-designer-discusses-new-characters-and-card-game-inspirations)
- **Balatro = poker hands + jokers.** The developer says "I don't play poker at all"; he set out to recreate a made-up card game he had played thousands of times with friends; the earliest prototype (weeks into development, Dec 2021) had **no jokers** — [PC Gamer via Yahoo](https://uk.news.yahoo.com/dont-play-poker-says-solo-212210290.html); [GamesRadar](https://www.gamesradar.com/games/roguelike/when-starting-development-on-his-hit-roguelike-balatro-creator-set-out-to-recreate-a-made-up-card-game-he-played-thousands-of-times-with-his-friends); [Game Developer on the first prototype](https://gamedeveloper.com/business/balatro-dev-gives-look-at-first-prototype-joker-poker)
- Balatro's signal that the hook worked: a friend revealed he had played the prototype for 20, 30 or 40 hours — [PC Gamer](https://pcgamer.com/games/roguelike/localthunk-had-made-hobby-games-in-the-past-but-realized-balatro-was-something-special-when-a-friend-revealed-he-had-played-it-for-20-30-or-40-hours)
- Balatro's commercial result: from amazement at 50,000 copies to 5 million sold — [Windows Central](https://www.windowscentral.com/gaming/the-numbers-on-that-page-made-no-sense-balatro-developer-recalls-his-amazement-at-selling-50-000-copies-of-his-game-which-went-on-to-sell-5-million)
- **Monster Train = deckbuilder + multi-floor tower defence**, found in a September 2018 game jam; the real-time element was dropped — [Digitally Downloaded Q&A](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html). PC Gamer's verdict: "a deckbuilder that tries to do it all and actually pulls it off" — [PC Gamer](https://www.pcgamer.com/monster-train-is-a-deckbuilder-that-tries-to-do-it-all-and-actually-pulls-it-off)
- **Cobalt Core = deckbuilder + positional ship combat** with a three-person crew whose card sets merge into one deck — [Wikipedia, Cobalt Core](https://en.wikipedia.org/wiki/Cobalt_Core)
- **Wildfrost = companions on a board with leaders, charms and tribes** (its countdown-timer combat is from my recall, not the retrieved snippets) — [Steam](https://store.steampowered.com/app/1811990/Wildfrost)

### Inferences
- **What the strong hooks share** (my synthesis): (1) one sentence of the form "deckbuilder, but [familiar thing]"; (2) the familiar thing is on screen at all times (poker hand, train floors, ship lanes), so a screenshot or 5-second clip explains it; (3) it changes a decision the player makes every turn, not once per run; (4) it creates new design space for cards and relics (jokers that care about suits; units that care about floors).
- **Dungeon Run's hook, in my words:** the Hearthstone a player already knows, as a fast roguelike with overpowered treasures. It leaned entirely on an existing audience and IP, which a new game does not have.
- **Implication for this project.** "Hearthstone combat + StS runs" is a genre statement, not a hook: Dungeon Run (2017), Path of Champions (2021) and several mobile titles already occupy it. The twist has to sit *inside* the Hearthstone turn. The weakest parts of Hearthstone-in-PvE identified in section 5 are good hunting grounds: the dead early mana turns, the invisible enemy plan, and board snowballing. A hook that fixes one of those is both a selling point and a design solution.
- **Process implication.** Balatro and Monster Train both found the hook by prototyping and cutting. Plan several cheap prototypes of candidate twists and keep the one that testers keep playing unprompted (Balatro's "20 to 40 hours" signal).

### Gaps
- **Not searched (budget ran out on this exact query):** Chris Zukowski / How To Market A Game on hooks, Jonas Tyroller, Game Maker's Toolkit, and sources for Inscryption, Slice & Dice, Luck Be a Landlord, Backpack Hero, Peglin and Dicey Dungeons. No sourced marketer or designer advice on hooks is included above.
- **Unverified recall (mechanics are common knowledge; attributions need checking):**
  - Inscryption (2021): creatures paid for by sacrificing other creatures, 4 lanes, a damage scale instead of health, wrapped in a meta-narrative. Slice & Dice: each hero is a die. Luck Be a Landlord: build the symbol pool of a slot machine. Backpack Hero: the inventory grid is the build. Peglin: Peggle-style pachinko shots deal the damage. Dicey Dungeons: dice are the energy placed onto equipment; each of 6 characters changes the rules. Wildfrost: every unit attacks when its visible counter reaches zero, and playing a card advances time; a winning party becomes the next run's final boss. (High confidence on all.)
  - Chris Zukowski (howtomarketagame.com) argues that genre choice is the largest marketing decision on Steam, that roguelike deckbuilders have been among the best-performing genres for small teams, and that a hook should be legible in the capsule and first screenshots; he often frames a good pitch as a familiar "anchor" plus a twist (medium confidence; paraphrase).
  - Ryan Clark (Brace Yourself Games) defines a hook as the thing that makes someone stop and want to know how it works, and rates game ideas on hooks before building (medium confidence).
  - Jonas Tyroller ("Game design is a search algorithm", 2023) recommends many fast prototypes, then selecting on fun, appeal and scope, where appeal means it looks compelling to the target audience at first glance (medium confidence).

---

## 8. Prototyping and balancing process

### Takeaway
The leaders instrumented from day one and iterated in public: Mega Crit ran a metrics server from the prototype stage and spent about two and a half years before a 14-month Early Access; Shiny Shoe went from a game-jam prototype (Sept 2018) to launch (May 2020) with internal pick-rate and win-rate dashboards; LocalThunk treated Balatro as a hobby for about 18 months and used a free demo as the market test.

### Cited Findings
- **Mega Crit / Slay the Spire**
  - Development began around 2015; Early Access came after about two and a half years of development, refinement and balance testing — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [GDC news](https://gdconf.com/news/learn-slay-spires-successful-metrics-driven-approach-game-balancing-gdc-2019)
  - Giovannetti recruited expert players from the Netrunner community for early feedback and balance testing — [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire); [PC Gamer](https://pcgamer.com/slay-the-spire-designer-discusses-new-characters-and-card-game-inspirations)
  - Even at an early prototype stage the team built a metrics server tracking every decision a player made (attributed to Giovannetti; the search tool did not say which of these two pages carries it) — [talk summary](https://lilys.ai/notes/1046045); [Wikipedia](https://en.wikipedia.org/wiki/Slay_the_Spire)
  - The analytics tool was home-made, hosted on Heroku, logging every tester game; it was combined with qualitative feedback, watching players and internal playtests. Rationale: too many cards to balance by hand with the team's headcount — [GDC news](https://gdconf.com/news/learn-slay-spires-successful-metrics-driven-approach-game-balancing-gdc-2019); [Game Developer](https://gamedeveloper.com/design/how-i-slay-the-spire-i-s-devs-use-data-to-balance-their-roguelike-deck-builder)
  - One blog claims every card and relic had pick and win rates tracked across millions of runs (single source; unverified) — [saschb2b design tensions](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/design-tensions)
  - The talk: "Slay the Spire: Metrics Driven Design and Balance", Anthony Giovannetti, GDC 2019 (about 35 minutes; free on YouTube per listings) — [Class Central listing](https://classcentral.com/course/youtube-slay-the-spire-metrics-driven-design-and-balance-165888)
  - Sequel process: hundreds of card ideas cut; Early Access planned for one to two years; one 2026 update alone changed 89 cards — [PC Gamer](https://www.pcgamer.com/au/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process/); [Notebookcheck](https://www.notebookcheck.net/Slay-the-Spire-2-gameplay-co-op-and-early-access-guide.1456105.0.html)
- **Shiny Shoe / Monster Train**
  - Game jam in September 2018, with a castle-themed, real-time first prototype; unusual ideas were tested and cut or kept — [Digitally Downloaded](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html)
  - Internal dashboards for card pick rates and clan-combination win rates — [Film Stories](https://filmstories.co.uk/gaming/monster-train-literally-a-train-full-of-monsters/)
  - A 2023 Game Maker's Notebook podcast with Mark Cooke covers conception and development (not transcribed) — [Game Maker's Notebook](https://gamemakersnotebook.libsyn.com/shiny-shoe-gmn)
- **LocalThunk / Balatro**
  - Started December 2021 as a three-week holiday project; abandoned for about three months from March 2022; resumed out of boredom — [LocalThunk, The Balatro Timeline](https://localthunk.com/blog/balatro-timeline-3aarh); [PC Gamer](https://www.pcgamer.com/games/localthunk-gave-up-making-balatro-for-3-months-but-resumed-because-i-was-bored-but-the-internet-was-out-so-i-couldnt-play-rocket-league)
  - "For the first 18 months of development, the only thing I was really concerned about was making [Balatro] high-enough quality for myself"; he then uploaded an in-progress build as a free demo, and after a few Reddit posts "people just started playing it" — [PC Gamer on the timeline](https://www.pcgamer.com/games/card-games/the-official-balatro-timeline-documents-the-history-of-2024s-biggest-game-as-its-developer-went-from-obsessed-with-making-it-to-shocked-at-the-reception)
  - Steam demo relaunched late September 2023 with the 20 Feb 2024 release date; total development about two and a half years — [PC Gamer via Yahoo](https://sg.news.yahoo.com/demo-poker-based-roguelike-balatro-180022160.html); [Wikipedia](https://en.wikipedia.org/wiki/Balatro)
  - He only "started properly playing the game" himself about a week before launch — [GamesRadar](https://www.gamesradar.com/games/roguelike/balatro-creator-started-properly-playing-the-game-myself-about-a-week-before-launch-and-had-a-pretty-emotional-moment-where-he-realized-its-actually-fun)
- **Blizzard / Hearthstone:** "Iterate fast" was the first of Eric Dodds's design lessons (GDC 2014); Dungeon Run was tuned by reordering bosses instead of re-statting them — [Game Developer](https://gamedeveloper.com/design/-iterate-fast-and-other-design-lessons-learned-from-i-hearthstone-i-); [GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs)
- **Community simulation tooling exists for StS** (map generators, RNG analysis, academic papers), showing that a deterministic, seeded rules engine invites automated analysis — [stsmapgen](https://github.com/yurkth/stsmapgen); [arXiv 2504.03918](https://arxiv.org/html/2504.03918v1)

### Inferences
- **Timeline benchmarks from the cited cases:** prototype-to-public of 18 to 30 months for teams of 1 to 3 (Balatro 26 months to launch, StS about 30 months to Early Access); about 20 months for a funded studio (Monster Train). A solo or tiny team should expect 3 to 6 months of prototyping before the core loop proves itself, since both Balatro and Monster Train changed fundamentally in that window.
- **Recommended instrumentation (derived from Mega Crit and Shiny Shoe):** log every run from the first external build: card offered/picked/skipped, relic picks, floor reached, cause of death, win flag, deck at death. The two key reports are pick rate and win rate when picked, per card and relic. This is cheap (Mega Crit used a small Heroku app).
- **Data-driven card definitions** (spreadsheet or JSON rows instead of hard-coded cards) are implied by the volume of changes these teams ship (89 card changes in one StS 2 patch) even though no source retrieved states the format.
- **Automated playtesting is plausible for a minion-combat game** because the rules engine is deterministic given a seed. Simple greedy or random bots playing thousands of fights can flag degenerate stat curves and unwinnable encounters before human tests. No reference studio was confirmed to do this (see Gaps); treat it as an opportunity, not an industry norm.

### Gaps
- **No source found on paper prototyping, spreadsheet-driven card data, or AI/simulation playtesting** in the reference studios (queries not run). 
- Playtest cadence (for example weekly Early Access patches) was not confirmed in retrieved text.
- **Unverified recall:**
  - StS shipped a patch nearly every week during Early Access, with a public beta branch (high confidence).
  - StS sold slowly in its first weeks (on the order of a couple of thousand copies) until streamers, including a large Chinese streamer, drove it to 1 million copies by mid-2018 (medium confidence).
  - Mega Crit released a dataset of tens of millions of runs to the community around 2020, which fans used for win-rate models (medium confidence).
  - Hearthstone itself was first prototyped on paper and in Flash by a two-person team (Eric Dodds, Ben Brode) before engineering started (high confidence).
  - Balatro reached 1 million sales in about a month and 5 million by January 2025 (medium to high confidence).

---

## 9. Onboarding, tutorials and drip-fed complexity (especially on mobile)

### Takeaway
I found almost no sourced material on onboarding this session; the few cited points are that Hearthstone's Dungeon Run doubled as a teaching tool, that Balatro gates its harder stakes one win at a time and restricts early boss variety, and that Path of Champions was credited with softening a CCG's learning curve. The detailed unlock patterns below are from recall and need verification.

### Cited Findings
- Dungeon Run's "educational benefits" for learning Hearthstone were a recognised side effect (Peter Whalen) — [GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs)
- Balatro: clearing a deck on one stake unlocks the next; ante 1 only draws from eight milder boss blinds, with the rest introduced at higher antes — [saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes); [TV Tropes](https://www.tvtropes.org/pmwiki/pmwiki.php/VideoGame/Balatro)
- Path of Champions: the roguelite format "softens the learning curve for casual players"; progression gates features (relics unlock at Legend Level 5; later adventures need star levels) — [Riwan substack](https://riwan.substack.com/p/lor-tpoc-wishlist-220524?s=w); [Riot Support, Relics](https://support.riotgames.com/ro-ro/legends-of-runeterra/gameplay/relics-the-path-of-champions)
- StS: each character starts with mostly basic cards plus 1 to 2 signature cards, so the first run teaches by play — [wiki, Cards](https://slaythespire.wiki.gg/wiki/Cards)
- StS 2 added a keyboard-only mode in 2026, an example of accessibility arriving during Early Access — [Notebookcheck](https://www.notebookcheck.net/Slay-the-Spire-2-gameplay-co-op-and-early-access-guide.1456105.0.html)
- Mobile ports exist for most references (Wildfrost and Dawncaster on the App Store; Pirates Outlaws and Night of the Full Moon are mobile-first), so mobile UI precedents can be studied directly — [App Store, Wildfrost](https://apps.apple.com/mx/app/wildfrost/id6462882621?l=en-GB); [App Store, Dawncaster](https://apps.apple.com/us/app/id1555459868)

### Inferences
- **The first run is the tutorial.** A 10-card starter of basic attack/defend cards (or vanilla minions) plus one signature card lets the game teach its core loop without a separate tutorial level.
- **Gate breadth, not depth.** Lock classes, the higher difficulty ladder and the stranger cards/relics behind the first few wins; keep the full core rules available from run one. This is the pattern shared by Balatro (stakes, restricted early bosses) and Path of Champions (feature unlocks by account level).
- **A Hearthstone-style game has more rules up front than StS** (mana, summoning sickness, attack targeting, taunt, hero power). Introduce keywords across the first act: for example act 1 enemies use only vanilla stats and taunt, later acts add further keywords. Dungeon Run could skip this because its players already knew Hearthstone; a new game cannot.

### Gaps
- **Not searched (budget):** tutorial design write-ups, mobile UX guidance for card games, first-time-user-experience data, unlock pacing statements from developers.
- **Unverified recall:**
  - StS (high confidence): minimal tutorial (a few tip pop-ups); only the Ironclad is available at first and other characters unlock in sequence; each character has 5 unlock tiers that add cards and relics to the pool; Ascension opens after the first win.
  - Balatro (medium to high confidence): a short guided first run; one deck at the start, others unlocked by play; about 45 of 150 jokers locked behind achievements-style conditions.
  - Monster Train (high confidence): a fixed clan pair for the first run; clans unlock in sequence and each clan's level 1 to 10 track adds cards and artifacts to the pool; Covenant opens after the first win.
  - Wildfrost (high confidence): a tutorial battle, then a hub town whose buildings unlock new cards, charms and tribes through challenges.
  - Dungeon Run (high confidence): no unlocks or meta-progression at all; Dalaran Heist later added unlockable hero powers and starting decks via play counters.
