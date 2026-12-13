# Closest analogues to "Hearthstone-style combat inside a Slay-the-Spire-style run", why some underperformed, and advice on finding a hook (WORKING DRAFT, research in progress, 13 Dec 2026)

Method note: all findings come from web-search result summaries (page fetching is unavailable in this environment). Search count so far: 8 of 40.

## Raw log (to be restructured)

### Hearthstone Dungeon Run (search 1)
- No GDC talk found. Design intent from interviews at launch (Nov–Dec 2017):
  - Dave Kosak: the whole Kobolds & Catacombs set was born from the idea of a Hearthstone roguelike; aim = flavour/storytelling of Adventures but "more replayable and always surprising". — https://news.blizzard.com/en-gb/article/21183937/hearthside-chat-with-dave-kosak-dungeon-runs ; https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs/
  - Kosak: "Dungeon Runs play so fast, it doesn't feel bad to lose" — https://www.gamesradar.com/in-hearthstones-kobolds-catacombs-dungeon-runs-play-so-fast-it-doesnt-feel-bad-to-lose-says-blizzard/
  - Peter Whalen: goal = fun and replayable, try different builds and Legendaries without owning them — https://www.gamespot.com/articles/blizzard-talks-hearthstones-kobolds-catacombs-rand/1100-6455573/
  - Structure: 10-card starting deck, 8 encounters of rising difficulty drawn from a pool of 48; after each win pick a themed set of 3 class cards; occasional Treasures (non-collectible) — https://www.mmorpg.com/hearthstone/previews/kobolds-and-catacombs-brings-the-roguelike-to-the-ccg-2000106927 ; https://www.gamespot.com/articles/how-the-single-player-dungeon-run-in-hearthstones/1100-6454666/
  - Ben Brode: mode is totally free, no cards needed. Dean Ayala: designed to bring back lapsed players. — https://www.gamesradar.com/hearthstones-ben-brode-reveals-his-favorite-decks-and-explains-that-whole-rapping-thing/

### Duels removal (search 2)
- Announced January 2024, removed 16 April 2024 (patch 29.2). Official reason: "difficult decision to discontinue support for the Duels Mode" to "shift our resources to where we feel they will have the most impact, including Traditional Hearthstone, Battlegrounds, and more" — https://playhearthstone.com/en-us/blog/24033780/ ; https://esports.gg/news/hearthstone/blizzard-removes-hearthstone-duels-in-patch-29-2/
- Maintenance burden: not a sealed pool like Standard, needs significant maintenance (Blizzard influencer manager "RidiculousHat") — https://esports.gg/news/hearthstone/blizzard-discontinues-hearthstone-duels-game-mode/
- No official player numbers. Blizzard Watch: "no official numbers" but traditional HS and Battlegrounds far more popular — https://blizzardwatch.com/2024/01/04/hearthstone-duels-mode-discontinued/ ; HSTopDecks inference "almost no one was playing" — https://www.hearthstonetopdecks.com/hearthstone-duels-game-mode-will-be-removed-in-april-2024/

### LoR January 2024 (search 3)
- Riot (Jan 2024): LoR "has faced financial challenges since launch, costing significantly more to develop and support than it generates"; team reduced; focus shifted to Path of Champions. Part of ~530 layoffs. — https://www.riotgames.com/en/news/2024-player-update ; https://dotesports.com/lor/news/legends-of-runeterra-to-be-drastically-scaled-back-due-to-financial-shortcomings ; https://www.dexerto.com/gaming/riot-games-announce-end-of-riot-forge-more-after-laying-off-530-employees-2491510/
- Eric Shen became executive producer; Dave Guskin stepped down — https://outof.games/news/7045-riot-details-the-future-of-legends-of-runeterra-one-more-set-path-of-champions-new-focus-more/
- An EARLIER (2022?) announcement had refocused on PvP and put PoC on the back burner — https://outof.games/news/4872-legends-of-runeterra-is-refocusing-on-pvp-path-of-champions-put-on-backburner-riot-developers-joining-other-teams/
- State of the game 2024: https://playruneterra.com/en-us/news/game-updates/state-of-the-game-2024

### LoR 2026 (search 5)
- Official news page late 2026: Xerath joins PoC in Patch 7.11 (live 4 Nov 2026) with "The Wicked Path" event; Azir joined in Patch 6.12 (3 Dec 2025). EP Eric Shen to give update on 2027. So PoC still receives champions/events as of Nov 2026. — https://playruneterra.com/en-us/news/ ; https://x.com/PlayRuneterra/status/2117327128765096198 ; https://x.com/PlayRuneterra/status/1995908514753987017

### Nowhere Prophet (search 4)
- Wccftech 8/10: card battles fun/intuitive, interface needs work; wounded follower cards removed from deck permanently if hit too many times — https://wccftech.com/review/nowhere-prophet-review-going-somewhere-good
- OpenCritic excerpts: brutal learning curve; steep difficulty may alienate — https://opencritic.com/game/7996/-
- MSPoweruser: strong card game hampered by minimal storytelling — https://mspoweruser.com/nowhere-prophet-review-card-game-pc-xbox-ps4/
- RAWG user: became repetitive — https://rawg.io/games/nowhere-prophet/reviews

### Cross Blitz (search 7)
- Critics generally favourable (Metacritic, scores 90 and 83 listed at GameFAQs) — https://en.wikipedia.org/wiki/Cross_Blitz ; https://gamefaqs.gamespot.com/pc/319999-cross-blitz/reviews
- Steam top-rated early-access review: roguelite mode lacks challenge, too many cards/stores/rewards, few limits on stacking upgrades; reviewer also alleges review bombing — https://steamcommunity.com/app/1619520/reviews?browsefilter=toprated
- Preview: battles less compelling than campaign writing/presentation — https://www.consolecreatures.com/preview-cross-blitz/

### Gwent: Rogue Mage (search 8)
- Metacritic PC 67 — https://www.metacritic.com/game/gwent-rogue-mage/critic-reviews/?platform=pc
- Complaints: runs samey; progress gated by level grind; single-round battles (not Gwent's best-of-3); thin content; boss difficulty/RNG; weak story; "not worth 10 bucks" — https://play.google.com/store/apps/details?id=com.cdprojekt.origins&hl=en_US&gl=US ; https://steamcommunity.com/app/1711950/reviews/?browsefilter=toprated ; https://apps.apple.com/us/app/gwent-rogue-mage/id1574504250?see-all=reviews&platform=iphone

(Search count: 18 of 40)

### PoC monetisation (search 9) — thin
- PoC is free for all LoR players; event pass has free and premium tracks; store bundles (pro-rated for owned champions) — https://sportskeeda.com/esports/full-list-rewards-can-obtained-players-legends-runeterra-the-path-champions-event-pass ; https://sportskeeda.com/esports/legends-runeterra-introduces-playing-boards-card-backs-bundles-patch-2-17-0
- May 2024: Riot announced Constellations = Level 6 Star Power for 20 champions; a player reply on X called the bundle pricing "predatory" (single opinion) — https://x.com/PlayRuneterra/status/1793326241023434867?lang=en

### LoR 2025 (searches 10, 14)
- Eric Shen: Head of Product Management on LoR, promoted to EP + Game Director in 2024 after shift to PoC — https://wiki.leagueoflegends.com/en-us/Eric_'Shen1138'_Shen
- TheGamer interview (c. May 2025, "sixteen months after the layoffs"): "Riot Wants To Invest In Legends of Runeterra"; leadership "really happy with the outcomes the team has been able to achieve over the last 15 or 16 months"; discussing how to grow team responsibly — https://www.thegamer.com/legends-of-runeterra-eric-shen-penelope-aretos-interview/
- Shen said team would shift focus back to PvP if it became the most popular mode again (Indonesian report of the interview) — https://hasagi.gg/riot-games-ternyata-masih-ingin-kembangkan-legends-of-runeterra-lebih-lanjut/
- Baidu wiki (weak source): Shen said resources moved to PvE "where player engagement was more concentrated"; 2025 Riot to increase investment and expand team; not in "maintenance mode"; major update later in 2025 — https://baike.baidu.com/en/item/Legends%20of%20Runeterra/3318740
- Shen post on Spirit Blossom (2025): Riot fell short in some areas; economy adjustments tied to event rewards — https://devtrackers.gg/legends-of-runeterra/p/848fc536-riot-update-on-spirit-blossom
- Dev update videos: March 2025, Sept 2025, March 2026 — https://www.youtube.com/watch?v=g-2DrizqutE ; https://www.youtube.com/watch?v=PsWvpE3ajPM ; https://www.youtube.com/watch?v=KnHXPstvALg
- Official interview page: https://playruneterra.com/en-us/news/game-updates/interview-with-lor-ep-riot-shen1138

### Battlegrounds / Hearthstone numbers (searches 11, 12)
- Blizzard 2020 stats: 23,539,539 active players worldwide in 2020; 669.2 million hours spent in Battlegrounds — https://outof.games/news/2634-hearthstone-had-235-million-active-players-in-2020-year-of-the-phoenix-stats/
- No Blizzard statement on Battlegrounds' share of playtime found.
- Sensor Tower (via MobileGamer.biz 15 Apr 2026; relayed by icon-era/gamerbychance): ~$1.33B lifetime iOS + Google Play spend as of March 2026; second among card battlers behind Pokémon TCG Pocket; excludes PC, ads, direct sales — https://icon-era.com/statistics/hearthstone-player-count/ ; https://gamerbychance.com/hearthstone-player-count/
- Third-party modelled MAU ~2.5M for Aug 2026; Blizzard official 100M+ lifetime players as of Nov 2018 — same sources
- Sensor Tower US Google Play store page: ~60k downloads and ~$1M revenue in one month (single-month, US Google Play only) — https://app.sensortower.com/overview/com.blizzard.wtcg.hearthstone?country=US

### HS solo adventures (search 13)
- Fan/reviewer praise: one site scored Tombs of Terror 9.5/10 and Dalaran Heist 10/10 ("probably Blizzard's best take on a card dungeon-crawler") — https://fantasywarden.com/games/hearthstone-solo-adventures
- Forum: later adventures completable in a couple of hours without challenge; requests for more Dalaran Heist/Tombs-type content — https://us.forums.blizzard.com/en/hearthstone/t/tombs-of-terror-and-dalaran-heist/20343
- Wikipedia: adventures phased out in favour of mini-sets; gated cards problem; free single-player missions instead — https://en.wikipedia.org/wiki/Hearthstone_expansions

### Monster Train (search 16)
- Origin: company-wide game jam at Shiny Shoe, Sept 2018; "Monster Train is not a CCG" (no F2P model, design only for buyers) — https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html
- GDC 2021 Independent Games Summit: 'Monster Train' Postmortem (Mark Cooke) — https://gdcvault.com/play/1027281/Independent-Games-Summit-Monster-Train
- "Poggable moments", analytics-heavy balance — https://screenrant.com/inkbound-monster-train-mark-cooke-interview/

### Wildfrost (search 17)
- MCV "When We Made… Wildfrost": first iteration didn't work; counter system (each action counts as a turn; units attack on timers); "designed to be difficult"; launch 12 Apr 2023 hovered ~60% positive on Steam ("Mixed"); Gaz: "quite hard seeing players react so negatively on launch"; planned difficulty/accessibility updates — https://mcvuk.com/business-news/when-we-made-wildfrost/ ; https://thetacomaledger.com/2023/05/08/review-new-indie-game-wildfrost-receives-unwarranted-mixed-reviews/
- Complaints: lack of information, unfair-feeling losses, boss not telegraphed — https://steamcommunity.com/app/1811990/discussions/0/3820783808423936957/

### Marvel Snap (search 18)
- GDC 2023 "Designing 'MARVEL SNAP'" (Ben Brode): three-minute battles, locations, doubling cube from backgammon; "little victories"; avg words on a card: Hearthstone 9, Snap 11; reward players in defeat; complexity vs depth — https://www.gdcvault.com/play/1029024/ ; https://mobilegamer.biz/second-dinners-ben-brode-reveals-marvel-snaps-recipe-for-success-literally/ ; https://www.youtube.com/watch?v=HjhsY2Zuo-c

(Search count: 27 of 40)

### PoC structure (search 19) — Riot support pages
- Champion Fragments are champion-specific; Stars cost 10 / 20 / 40 fragments for 1 / 2 / 3 stars; each star unlocks a stronger Star Power — https://support.riotgames.com/en-us/legends-of-runeterra/gameplay/champion-levels-and-stars-the-path-of-champions ; https://support.riotgames.com/zh-cn/legends-of-runeterra/gameplay/champion-fragments-the-path-of-champions
- Fragments mostly from Cosmic Vaults (daily/weekly quests, Legend Level, campaign/world adventure completion, chapter quests) — same
- Relics = equippable items with stats and passives; Champion Level (XP from adventures) grants deck upgrades, items, relic slots — https://support.riotgames.com/en-us/legends-of-runeterra/gameplay/guide-to-the-path-of-champions
- Legend Level = account-wide progression via Legend Points (first-time adventure clears, quests); support page says max 30, wiki lists more (support page may be outdated) — https://support.riotgames.com/en-us/legends-of-runeterra/gameplay/legend-level-the-path-of-champions ; https://wiki.leagueoflegends.com/en-us/LoR:Progression
- Two adventure types: World Adventures and Champion Campaigns — support guide
- Fan wishlist (Riwan, May 2022): loves mode after hundreds of hours; asks for less grind for advanced players — https://riwan.substack.com/p/lor-tpoc-wishlist-220524?s=w

### Zukowski (search 23, howtomarketagame.com only)
- "Leftover research from 2025" (15 Dec 2025): 10 roguelike deckbuilders hit 1,000 reviews in 2025 = 4.87% success rate; argues the genre is unfairly singled out as oversaturated — https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/
- "90% of your success depends on you having a good game that is in a genre that everyone is interested in"; "customers will be comparing your game to the number 1 game in your game's genre"; state genre + hook up front, show what players DO; prototype cheap first — https://howtomarketagame.com/2022/08/30/4-myths-about-looking-at-the-market-to-determine-what-type-of-game-to-make/ ; https://howtomarketagame.com/wp-content/uploads/2023/05/Zukowski_60MistakesEbookV1.pdf
- Other blogs: best Spire-likes add "a unique mechanical hook that fundamentally changes how you approach each run"; "roguelike deckbuilder" became a clickbait tag — https://choostgames.com/blog/games-like-slay-the-spire/ ; https://shrunkenshrine.com/2022/11/27/roguelike-deck-building-games-a-chronological-exploration/

### LocalThunk (search 21)
- Balatro: "indie take on solitaire with a poker coat of paint"; inspired by Big Two (Cantonese shedding game) + Luck Be a Landlord (roguelike without an enemy, chase a score); does not play poker; poker terminology (blinds, antes, chips) used for cohesion and because people are more willing to engage with familiar terms; Jokers added when early iteration felt lacking; Balatro was the first deckbuilder he ever played — https://rogueliker.com/balatro-interview/ ; https://www.pcgamer.com/i-dont-play-poker-at-all-says-solo-developer-who-made-the-poker-roguelike-i-cant-stop-playing/ ; https://www.gamedeveloper.com/business/localthunk-knew-balatro-needed-to-draw-players-in-with-poker ; https://80.lv/articles/developer-of-poker-deckbuilder-doesn-t-play-poker

### Slay the Spire (search 22)
- GDC 2019 "Slay the Spire: Metrics Driven Design and Balance" (Anthony Giovannetti) — https://www.gdcvault.com/play/1025731/-Slay-the-Spire-Metrics
- Intent system was not in original design; several systems tried before it — https://justingarydesign.substack.com/p/anthony-giovannetti-crafting-slay

### Jonas Tyroller / GMTK (search 24)
- GMTK (Mark Brown) "How to find amazing game ideas": Tyroller prefers "appeal" over hooks; Thronefall came from fantasy of building/defending a small kingdom — https://gmtk.substack.com/p/how-to-find-amazing-game-ideas
- Tyroller on X (Oct 2025): "what I mean with hook are specifically mechanics"; "Your game doesn't need mechanics that set it apart"; four pillars fun, appeal, scope, monetisation — https://x.com/JonasTyroller/status/1975865203263996399 ; https://opgamemarketing.substack.com/p/the-indie-survival-guide-to-game
- Thronefall team spent ~1 month on a card-game version, then scrapped it; prototype for fun + appeal + scope — https://newsletter.pragmaticengineer.com/p/thronefall

### Ryan Clark / Brace Yourself (search 25)
- BYG publishing wants games "hooky and unique in some way, replayable and deep, in a genre that has a reasonably sized player base" — https://www.gamedeveloper.com/business/brace-yourself-games-transitions-to-indie-game-publishing
- Secondary: a hook should be unexpected and something players actually want — https://www.valadria.com/making-games-that-pay-the-bills/

### Ball x Pit (search 26)
- Kenny Sun / Devolver; launched 15 Oct 2025 (PS5, Xbox, Switch, PC; Game Pass), Switch 2 on 28 Oct; 400K by late Oct; 1M announced 2 Dec 2025; three free updates in 2026 — https://www.gematsu.com/2025/12/ball-x-pit-sales-top-one-million-three-free-content-updates-set-for-2026 ; https://www.gamespot.com/articles/ball-x-pit-hits-1-million-copies-sold-and-will-roll-out-three-free-updates-next-year/1100-6536655/ ; https://cogconnected.com/2025/12/ball-x-pit-has-sold-1-million-copies-and-is-releasing-three-free-updates-next-year/

### Balatro-likes 2026 (search 27)
- Dice A Million (dice; PC Gamer March 2026 "like Balatro on steroids") — https://www.pcgamer.com/games/roguelike/this-dice-rolling-roguelite-is-like-balatro-on-steroids-and-its-bosses-are-pure-evil/
- Beyond Words (Scrabble roguelike, 9 Apr 2026, "Balatro meets Scrabble") — https://en.wikipedia.org/wiki/Beyond_Words_(video_game)
- CloverPit 100K+ wishlists after announcement — https://en.wikipedia.org/wiki/CloverPit
- Pool of Madness (billiards + Lovecraft) — https://www.notebookcheck.net/New-game-is-like-Balatro-but-with-billiards-and-Lovecraftian-horror-out-today-on-Steam.1449031.0.html
- Die in the Dungeon, Gambonanza (chess) listed — https://www.gamespot.com/gallery/best-games-like-balatro/2900-7117/
- ForgeTax $2.99, 53% positive — https://balatrohq.com/guides/games-like-balatro/
- "I tried every Balatro-like game I could find in Next Fest AGAIN" (June 2025) — https://nosmallgames.com/2025/06/i-tried-every-balatro-like-game-i-could-find-in-steam-next-fest-again/
