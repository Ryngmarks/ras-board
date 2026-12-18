# Twisten och tempot avgör ditt Hearthstone-roguelite

*Researchrapport. Underlaget samlades in den 13 december 2026.*

**Så ska siffrorna läsas.** Nästan allt underlag kommer från sammanfattningar av sökresultat, inte från läsning av hela sidor, eftersom sidhämtning var blockerad för de flesta webbplatser. Undantagen är Steams butikssidor (lästa direkt den 13 december 2026), Apples utvecklarsidor och Godots dokumentation. Rapporten skiljer därför på fyra slags uppgifter: **bekräftat** (utvecklare, plattform eller butikssida), **uppskattning** (tredjepartstjänster som AppMagic, Sensor Tower och Gamalytic), **spelarröster** (anekdoter från forum och butiksrecensioner) och **vår bedömning** (forskarnas egna slutsatser och räkneexempel). Reddit gick inte att läsa alls; spelarrösterna kommer från Steam-forum, ResetEra, HearthPwn, Blizzards forum samt recensioner i App Store och Google Play.

## 1. Sammanfattning

**Ett roguelite-kortspel med strider i Hearthstone-stil går att bygga för en till tre personer på ungefär två till fyra år, men utfallet avgörs av om twisten gör striderna korta, läsbara och tydligt annorlunda, inte av antalet kort eller hur påkostad grafiken är.**

- **Marknaden är stor men toppstyrd.** Slay the Spire 2 sålde 3 miljoner exemplar första veckan (bekräftat, [PC Gamer](https://www.pcgamer.com/games/card-games/even-though-i-threw-out-my-back-from-overworking-im-feeling-high-in-spirits-slay-the-spire-2-sold-3-million-copies-in-its-first-week/)). Samtidigt hade **316 roguelike-deckbuilders** släppts på Steam 2026 fram till den 27 september, och bara omkring **5 %** av genrens spel når 1 000 recensioner ([Steam Page Analyzer](https://www.steampageanalyzer.com/niches/roguelike-deckbuilder), [How To Market A Game](https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/)).
- **Konceptet är den största risken.** De spel som legat närmast "kortspelsregler i en run" har sålt sämst i genren (723–1 592 Steam-recensioner), medan succéerna har byggt om stridens form. Hearthstones egna sololägen var gratis, och Legends of Runeterras Path of Champions är fortfarande gratis på samma telefoner.
- **Efterfrågan finns ändå.** Tio oberoende forumtrådar och recensionssidor efterfrågar ett solo-roguelike med Hearthstone-lik strid, och ingen av dem nämner ett premiumspel för mobil som fyller platsen (spelarröster). Att just din produkt efterfrågas är en slutsats, inte ett belagt faktum.
- **Designsvaret** är 6–10 strider på 3–4 minuter per run, en run på 20–30 minuter, fiender med synlig plan, belöningar som tydligt styr bygget och ingen köpt eller grindad styrka (vår bedömning, byggd på analogierna i avsnitt 2 och 5).
- **Ett konkret basförslag** finns i avsnitt 6. Fienden spelar en öppen kö med kort som du kan kapa; det du stjäl försvarar dig i striden och blir din lek efteråt.
- **Omfattning:** två klasser och 150–180 kort räcker för en offentlig demo, 3–4 klasser och 250–350 kort för 1.0 (vår modell).
- **Tid och pengar:** arbetstid är budgeten. Jämförbara spel tog ungefär två till fyra år för en till två personer. Inget jämförbart spel har en offentlig budget, så alla totalsummor i avsnitt 10 är vår modell.
- **Det som inte gick att belägga:** konverteringsgrad för upplåsningsköp i genren, budgetar för jämförbara spel, spelarbeteende i Hearthstones sololägen, genrespecifik retention på mobil och effekten av AI-kodverktyg på tidsplanen.

**Fyra rekommendationer**

| Beslut | Rekommendation | Huvudskäl |
|---|---|---|
| Designrisken i Hearthstone-striden | Låt twisten lösa stridens tre strukturproblem: döda första turer, osynlig fiendeplan och brädövertag som avgör tidigt. Testa minst tre till fem varianter på papper innan någon kod skrivs. | De närmaste försöken föll på det som låg runt striden och på längden; succéerna ändrade stridens form. |
| Spelmotor | Godot 4.8 med GDScript och en regelkärna som är oberoende av motorn. Unity är det säkra alternativet. | Gratis, MIT-licens, Slay the Spire 2 är byggt i Godot; C# på mobil är fortfarande experimentellt i Godot. |
| Affärsmodell | Betala en gång: premium på Steam, gratis nedladdning med en enda upplåsning (eller ren premium) på mobil, betald expansion senare. Inget free-to-play. | Spelare berömmer engångsköp vid namn; free-to-play kräver live-drift och annonsköp. |
| Steam eller mobil först | Steam först, med gränssnittet designat för telefon från dag ett och mobilsläpp tätt inpå. | Steam har gratis upptäcktskanaler (demo, Next Fest, wishlists); PC-succéer flyttar ner till mobil, mobilspel flyttar sällan upp. |

## 2. Marknaden och referensspelen

**Genren är stor och växande men toppstyrd: ett fåtal spel tar nästan alla intäkter, och de spel som har flyttat kortspelsregler rakt in i en run har sålt sämst.**

### Referensspelen i siffror

| Spel | Team och utvecklingstid | Steam-recensioner 13 dec 2026 | Försäljning eller intäkt (typ av uppgift) | Mobil |
|---|---|---|---|---|
| [Slay the Spire](https://store.steampowered.com/app/646570/) | 2 grundare, ca 2,5 år till early access och 14 månader där ([Edge](https://www.pressreader.com/australia/edge/20190620/282351156287993)) | 195 826, 97 % positiva | 1,5 miljoner+ (bekräftat 2019, [Game Developer](https://gamedeveloper.com/business/after-a-worrisome-start-i-slay-the-spire-i-has-sold-more-than-1-5-million-copies)); 5,5–8,1 miljoner (uppskattningar som spretar, [Raijin](https://raijin.gg/app/646570/Slay_the_Spire)) | iOS 2020 för 9,99 USD, Android 2021; ca 12,5 miljoner USD (uppskattning, [MobileGamer.biz](https://mobilegamer.biz/the-indie-games-quietly-making-millions-on-mobile/)) |
| [Slay the Spire 2](https://store.steampowered.com/app/2868840/) | Mega Crit, byggt i Godot, early access sedan 5 mars 2026 | 245 148, 93 % | 3 miljoner första veckan (bekräftat); ca 7,9 miljoner på åtta månader (uppskattning, [TechPowerUp](https://www.techpowerup.com/354977/slay-the-spire-2-sold-nearly-8-million-units-on-steam-in-just-8-months)) | Ingen mobilplan hittad |
| [Balatro](https://store.steampowered.com/app/2379780/) | 1 person, ca 26 månader ([LocalThunk](https://localthunk.com/blog/balatro-timeline-3aarh)) | 164 204, 98 % | 5 miljoner (bekräftat januari 2025, [Gematsu](https://www.gematsu.com/2025/01/balatro-sales-top-five-million)) | Ca 4,4 miljoner USD på två månader ([PocketGamer.biz](https://www.pocketgamer.biz/balatro-nears-44m-on-mobile-amid-a-sudden-spending-surge)); ca 21 miljoner USD totalt (uppskattning, [Pocket Tactics](https://www.pockettactics.com/premium-mobile-games-increase)) |
| [Inscryption](https://store.steampowered.com/app/1092790/) | Föddes ur ett helgjam ([Wikipedia](https://en.wikipedia.org/wiki/Inscryption)) | 137 225, 96 % | 1 miljon på under tre månader (bekräftat, [Game Developer](https://gamedeveloper.com/business/demonic-deck-builder-inscryption-passes-1-million-sales)) | – |
| [Monster Train](https://store.steampowered.com/app/1102190/) | Shiny Shoe, studio med 19 anställda 2025 | 20 016, 96 % | 1,5 miljoner+ på alla plattformar ([GamesPress](https://www.gamespress.com/Monster-Train-2-Announced-for-2025-Launch-on-PC-and-Consoles-Play-the-)) | iOS, priset sänkt från 9,99 till 5,99 USD |
| [Wildfrost](https://store.steampowered.com/app/1811990/) | 2 personer, ca 37 månader ([MCV](https://mcvuk.com/business-news/when-we-made-wildfrost/)) | 8 237, 91 % | Ingen offentlig siffra | Gratis till första bossen, 6,99 USD för resten |
| [Cobalt Core](https://store.steampowered.com/app/2179850/) | 2 personer, ca 24 månader | 4 171, 96 % | Ingen offentlig siffra | – |
| [Dawncaster](https://store.steampowered.com/app/3966890/) (mobil först) | 2 kärnpersoner, ca 5 år av uppdateringar | 302 | 250 000+ mobilnedladdningar ([Games Press](https://www.gamespress.com/Dawncaster-asks-What-if-your-favorite-RPG-is-a-card-game)) | 4,99 USD plus expansioner för 4,99–5,99 USD |

Vår bedömning är att ett hyllat spel i mellanskiktet (omkring 4 000 recensioner, som Cobalt Core) motsvarar ungefär 75 000–145 000 sålda exemplar, räknat med 20–35 exemplar per recension. Det är en tumregel, inte en belagd siffra.

### Oddsen för ett nytt spel

Utbudet växer snabbare än antalet träffar. Antalet nya roguelike-deckbuilders på Steam gick från 143 (2024) till 224 (2025) och 316 fram till slutet av september 2026; **38 % når 100 recensioner mot 17,3 % för Steam som helhet** ([Steam Page Analyzer](https://www.steampageanalyzer.com/niches/roguelike-deckbuilder)). Chris Zukowski räknar tio spel i genren som nådde 1 000 recensioner under 2025, en träffgrad på 4,87 % ([How To Market A Game](https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/)). Taggens medianintäkt uppskattas till omkring 3 100 USD och medelvärdet till omkring 380 000 USD; 54 % av spelen tjänar under 5 000 USD och 4 % över en miljon ([games-stats](https://games-stats.com/steam/tags/?sort=revenue-median), uppskattning). Vår bedömning är att oddsen är ungefär en på tre att nå en liten publik och en på tjugo att nå en kommersiellt meningsfull. Siffrorna kommer från söksammanfattningar av analystjänster och har inte kontrollerats mot källsidorna.

Ett varnande exempel är Bramble Royale: 4 117 wishlists gav 8 049 USD och 703 sålda exemplar första veckan, och analysen pekar på att spelet "saknade en säljbar hook" trots hög kvalitet ([GameDiscoverCo](https://newsletter.gamediscover.co/p/why-did-this-excellent-roguelike)).

### De närmaste föregångarna

Striden i sig var oftast omtyckt i de här spelen. Det som brast låg runt den.

| Försök | Utfall | Vad som höll | Vad som brast |
|---|---|---|---|
| [Nowhere Prophet](https://store.steampowered.com/app/681730/) | 723 recensioner, 77 % | Striden | Utvecklarens egen efterhandsanalys: lägsta svårighetsgraden för hård, runs "långt över en timme", berättelsen fångar inte ([Sharkbomb](https://sharkbombs.itch.io/nowhere-prophet/devlog/1277002/3-lessons-for-the-next-game)) |
| [Cross Blitz](https://store.steampowered.com/app/1619520/) | 1 592 recensioner, 75 % | "I stort sett Hearthstone för en spelare", många arketyper | Roguelite-läget för lätt, AI:n "missar uppenbara drag", lång dialog före strid ([Steam-recensioner](https://steamcommunity.com/app/1619520/reviews?browsefilter=toprated)) |
| [Gwent: Rogue Mage](https://store.steampowered.com/app/1711950/) | 1 301 recensioner, 54 %, Metacritic 67 | Lärbara fiender | Likartade runs, nivålåst grind, en enda runda per match tar bort resursspänningen ([negativa recensioner](https://steamcommunity.com/app/1711950/negativereviews/?browsefilter=toprated)) |
| Hearthstone Dungeon Run (2017, gratis) | Inga engagemangssiffror från Blizzard | 8 bossar ur en pool på 48, skatter, "löjligt omspelbart" ([Kotaku](https://kotaku.com/dungeon-run-is-the-single-player-mode-hearthstone-alway-1821131145)) | Tunna belöningar, en timmes förlust utan något kvar, formatet stelnade utan uppdateringar |
| Hearthstone Rumble Run och Dalaran Heist | – | – | "I princip slumpmässigt", ingen byggstyrning; "komplexitet har gränser när AI-motståndaren är svag" ([Hearthstone Top Decks](https://www.hearthstonetopdecks.com/the-lazy-adventures-of-rikkar-what-went-wrong-with-rumble-run/)) |
| Legends of Runeterra: Path of Champions (gratis) | Uppdateras fortfarande, 2026 utropat till "Year of PvE" ([RiotGrove](https://riotgrove.com/articles/legends-of-runeterra/news/lor-2026-roadmap-patch-72-the-year-of-pve)) | PvE-kort som får "bryta många regler" ([Prima Games](https://primagames.com/gaming/legends-of-runeterra-path-of-champions-interview)) | Minimal deckbuilding, grind eller betalning för framsteg (spelarröster) |

Riot skrev i januari 2024 att Legends of Runeterra kostade "betydligt mer att utveckla och driva än det genererar" och skar ner teamet och riktade om det mot Path of Champions ([Riot](https://www.riotgames.com/en/news/2024-player-update)). Blizzard tog bort Duels i april 2024 eftersom läget krävde "betydande underhåll" ([Blizzard](https://playhearthstone.com/en-us/blog/24033780/)). Vår slutsats är att analogierna bekräftar intresse men inte intäkter, och att prisankaret för "Hearthstone, fast som run" i dag är noll kronor.

### Mobilmarknaden

Free-to-play står för 96 % av nedladdningarna, men antalet premiumsläpp ökade med 77 % till omkring 750 under 2025 ([Pocket Tactics](https://www.pockettactics.com/premium-mobile-games-increase)). De stora premiumintäkterna på mobil är portar av PC-succéer. Mobilfödda kortspel landar lägre: Meteorfall: Krumit's Tale gav **92 300 USD netto**, varav 22 600 USD första veckan och 57 % från iOS ([GameDiscoverCo](https://newsletter.gamediscover.co/p/iosandroid-sales-deep-dive-meteorfall)), och Card Crawl omkring 100 000 USD första året ([Pocket Gamer](https://www.pocketgamer.com/card-crawl/its-card-crawls-first-anniversary-so-tinytouchtales-released-sales-numbers-spoil)). Ball x Pit tog in omkring 280 000 USD på mobil de första veckorna mot ungefär 8 miljoner USD på Steam första månaden ([Gamigion](https://www.gamigion.com/pc-games-to-mobile-to-port-or-not-to-port/), uppskattningar). Vår bedömning är att mobil ger 5–20 % av Steam-intäkten för en port som inte är ett fenomen.

## 3. Varför spelare spelar och spelar om

**Spelare stannar för variation mellan runs, känslan av att bli bättre och kombinationer som "knäcker spelet", och de lämnar när slumpen avgör, när innehållet tar slut eller när spelet inte respekterar deras tid.**

### Vad utvecklarna säger

Mega Crit gör starka kombinationer medvetet, eftersom ingen motspelare drabbas, och vill att spelare ska "knäcka spelet" ([Game Developer](https://www.gamedeveloper.com/disciplines/road-to-the-igf-mega-crit-games-i-slay-the-spire-i-), [GamesRadar](https://www.gamesradar.com/games/roguelike/slay-the-spire-2-devs-want-you-to-break-the-game-as-thats-part-of-the-fun-of-deckbuilders-and-if-somethings-busted-they-can-do-one-of-their-favorite-things-nerf-cards)). När studion prövade en mindre kortpool i uppföljaren "hatade" testspelarna det ([PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-dev-says-an-early-idea-was-to-actually-reduce-the-card-pool-but-players-hated-it-we-need-new-stuff/)). Hearthstones Dave Kosak beskrev Dungeon Run som så snabbt att "det inte känns illa att förlora" ([GamesRadar](https://www.gamesradar.com/in-hearthstones-kobolds-catacombs-dungeon-runs-play-so-fast-it-doesnt-feel-bad-to-lose-says-blizzard/)).

### Vad spelarna säger

Tabellen räknar oberoende trådar och recensionssidor i ett urval på 38 söksammanfattningar. Den visar vad som återkommer i urvalet, inte hur vanligt något är bland alla spelare.

| Tema | Riktning | Källor |
|---|---|---|
| Slumpen känns avgörande och går inte att parera | Lämnar | 10 |
| Upprepning, innehållet är förbrukat | Lämnar | 10 |
| Vill ha ett solo-roguelike med Hearthstone-lik strid | Efterfrågan | 10 |
| Svårighetstoppar och dålig balans | Lämnar | 9 |
| Engångsköp utan annonser på mobil | Uppskattar | 9 |
| Grind, obligatorisk meta-progression, köpt styrka | Lämnar | 8 |
| Variation mellan runs | Spelar | 7 |
| Bemästrande: skicklighet slår tur | Spelar | 7 |
| Förlorade sparfiler och synk som raderar runs | Lämnar | 6 |
| Liten text, oläsliga bräden, oprecis touch | Mobilklagomål | 5 |
| Stor synergiutdelning | Spelar | 4 |
| Snabb omstart | Spelar | 3 |

Tre mönster är användbara för designen.

- **Klagomålen på slump gäller slump utan motdrag.** Spelare beskriver dåliga startkort, belöningar som inte går att bygga en vinnande lek av och fel dragordning mot sista bossen, till exempel i [Roguebook](https://steamcommunity.com/app/1076200/discussions/0/3033725235494095482/). Försvararna svarar i samma trådar att slump är genren.
- **Upprepning handlar om fiender och händelser mer än om kort.** En Rogue Mage-spelare hade inte "sett en enda ny fiende på fem timmar"; Dawncaster-recensenter skriver att "fienderna blir gamla" trots över 1 100 kort ([Rogue Mage](https://steamcommunity.com/app/1711950/reviews/?browsefilter=toprated), [Dawncaster](https://apps.apple.com/us/app/dawncaster-deckbuilding-rpg/id1555459868?see-all=reviews&platform=ipad)).
- **Tvånget att spela "en run till" kan överleva nöjet.** Balatro-spelare beskriver "intensivt beroende ett tag, sedan svår utbrändhet" ([Steam](https://steamcommunity.com/app/2379780/discussions/0/553491101355406348/)).

### Meta-progression, svårighet och längd

Majoriteten i trådarna accepterar upplåsningar som breddar poolen av kort och föremål och avvisar permanenta stat-uppgraderingar; Slay the Spire nämns som den godtagbara modellen ([ResetEra](https://www.resetera.com/threads/im-starting-to-feel-that-stat-based-meta-progression-is-starting-to-ruin-roguelites-generally-speaking.1509337/)). En minoritet med lite speltid vill att varje session lämnar något kvar: "har jag bara 20–30 minuter om dagen vill jag göra NÅGOT framsteg" ([ResetEra](https://www.resetera.com/threads/do-you-like-meta-progression-in-your-roguelikes-roguelites.1341955/)). Balatro kombinerar rena upplåsningar med ett val att låsa upp allt direkt ([TouchArcade](https://toucharcade.com/2024/03/18/balatro-interview-mobile-port-localthunk-dlc-plans-updates-new-jokers-demo-feedback/)).

Både Wildfrost och Balatro sänkte grundsvårigheten efter lansering. Wildfrost låg på omkring 60 % positiva recensioner vid släppet på grund av saknad information och upplevd orättvisa, och återhämtade sig till 91 % ([MCV](https://mcvuk.com/business-news/when-we-made-wildfrost/)). Monster Trains svårighetsstege Covenant beskrivs av utvecklarna som spelets "elder game" ([Digitally Downloaded](https://www.digitallydownloaded.net/2020/02/developer-q-a-monster-train-a-deckbuilding-roguelike-with-a-hellish-theme.html)). Inget uttalat mål för vinstandel från någon designer hittades.

Spelare rapporterar 30–60 minuter per run i Slay the Spire, Balatro och Monster Train, och att Fast Mode kortar en Slay the Spire-run till "9–20 minuter" ([Steam](https://steamcommunity.com/app/646570/discussions/0/3288067088118024803/)). Ingen i urvalet anger en ideal längd på telefon. Det mobilspelare upprepar är att en run måste överleva ett avbrott: Slay the Spires Android-recensioner pekar ut att strider inte sparas mitt i ([Google Play](https://play.google.com/store/apps/details?id=com.humble.SlayTheSpire&hl=en_CA)).

## 4. Vad måste vara bra och vad kan vara okej

**Lägg toppkvaliteten på stridens kärna, byggstyrningen, läsbarheten på telefon, rättvis slump och en driftsäker sparfunktion; nästan allt annat kan vara bra nog eller vänta.**

Betygen (1–5) är vår bedömning utifrån underlaget. "Vikt" avser betydelse för spelarna, "kostnad" avser arbetsinsats för ett litet team.

| # | Område | Klass | Vikt | Kostnad | Motivering |
|---|---|---|---|---|---|
| 1 | Stridens kärna och twisten: en strid på 3–4 minuter som inte liknar något annat | Måste vara utmärkt | 5 | 4 | Föregångarna utan egen form stannade under 1 600 recensioner; succéerna ändrade stridens form (avsnitt 2 och 5). |
| 2 | Byggstyrning och synergier: belöningar som låter spelaren forma och "knäcka" leken | Måste vara utmärkt | 5 | 4 | Mega Crit bygger medvetet för starka kombinationer; Rumble Run föll på att bygget inte gick att styra ([HSTD](https://www.hearthstonetopdecks.com/the-lazy-adventures-of-rikkar-what-went-wrong-with-rumble-run/)). |
| 3 | Läsbarhet och touchkontroll på telefon | Måste vara utmärkt | 5 | 3 | Slay the Spires mobilversion kritiserades för "nästan oläsligt liten" korttext och oavsiktliga drag ([App Store](https://apps.apple.com/us/app/slay-the-spire/id1491530147)); Monster Trains staplade enheter blir "oläsliga" på iPhone. |
| 4 | Rättvis slump och synlig fiendeplan | Måste vara utmärkt | 5 | 3 | Vanligaste skälet att sluta i urvalet (10 källor); Wildfrost låg på ca 60 % vid släppet av just detta skäl. |
| 5 | Spara och återuppta exakt, stabilitet | Måste vara utmärkt | 5 | 2 | Förlorade runs ger de argaste recensionerna; billigt om regelkärnan sparar efter varje kommando (avsnitt 9). |
| 6 | Variation i fiender, bossar och händelser | Ska vara bra nog vid släpp, växa sedan | 4 | 4 | Upprepning är lika vanligt som slump bland skälen att sluta; Dungeon Run hade 48 bossar för 8 platser ([HearthPwn](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run)). |
| 7 | Svårighetskurva och svårighetsstege | Ska vara bra nog, justeras med data | 4 | 3 | Wildfrost och Balatro sänkte svårigheten efter släpp; stegen är spelets långa svans (Covenant). |
| 8 | Tempo: animationshastighet, hoppa över, snabb omstart | Ska vara bra nog | 4 | 2 | Fast Mode halverar rapporterad run-tid; Roguebook kritiseras för animationer som inte går att hoppa över. |
| 9 | Spelkänsla och ljudåterkoppling ("juice") | Ska vara bra nog | 4 | 3 | Balatros stegrande ljud och effekter lyfts i recensioner ([Engadget](https://www.engadget.com/gaming/engadgets-balatro-of-the-year-140021244.html)). |
| 10 | Butikssida: capsule, första skärmbilderna, trailer, en säljande mening | Ska vara bra nog | 4 | 2 | Bramble Royale föll på saknad hook; ett capsule-byte gav 9,6 % mot 6,7 % klickfrekvens i ett fall ([HTMAG](https://howtomarketagame.com/2020/11/23/why-your-steam-page-matters/)). |
| 11 | Onboarding: första run är tutorial | Ska vara bra nog | 4 | 2 | Balatro valde pokerns ordförråd för att sänka tröskeln ([Game Developer](https://www.gamedeveloper.com/business/localthunk-knew-balatro-needed-to-draw-players-in-with-poker)); Wildfrost straffades för saknad information. |
| 12 | Sammanhållen, läsbar grafisk stil | Ska vara bra nog | 3 | 4 | Slay the Spires grafik kallades "rudimentär" utan att det skadade försäljningen; Wildfrost berömdes för läsbart UI ([Pocket Tactics](https://www.pockettactics.com/wildfrost/review)). |
| 13 | Upplåsningar och meta-progression (bara nya val, ingen styrka) | Ska vara bra nog | 3 | 2 | Majoritetsåsikten i spelartrådarna; Roguebook (84 %) kritiseras främst för grind. |
| 14 | Antal kort och klasser vid släpp | Kan vara okej, växer i early access | 3 | 5 | Slay the Spire gick ut i early access med två karaktärer; Pirates Outlaws 2 beskriver "spelbarhet 90 %, innehåll 30 %" ([Steam](https://store.steampowered.com/app/3025160)). |
| 15 | Musik | Kan vara okej | 2 | 2 | Inget i underlaget pekar ut musik som skäl att stanna eller sluta. |
| 16 | Berättelse, animerade figurer, dagliga utmaningar, controllerstöd, konsolversion, molnsynk mellan plattformar | Kan vänta | 2 | 3–5 | Animerade enheter kostar 2 500–7 000 USD per figur; inga data visar att dagliga utmaningar ger intäkter. Cross-save efterfrågas ofta men först när spelet finns på två plattformar. |

Skiljelinjen är tydlig i spelarrösterna: det spelare berömmer handlar om själva run-upplevelsen, det de klagar på handlar om rättvisa och respekt för deras tid. Ett nytt spel bedöms lika mycket på den andra gruppen som på den första.

## 5. Kärndesign: spelloop, run-struktur, rundor i Hearthstone-stil och en egen twist

**Behåll Hearthstones begripliga byggstenar, men bygg om stridens form: få och korta strider mot fiender med synlig plan, och en twist som verkar inne i varje tur och löser stridens strukturproblem.**

### Spelloop och run-struktur

Genrens loop är beprövad: en liten startlek, strid, val av ett kort bland tre, passiva föremål som böjer reglerna, synlig fiendeavsikt och en svårighetsstege efter första vinsten. Det finns två familjer av run-struktur. Slay the Spire har en förgrenad karta över tre akter med sju nodtyper ([wiki](https://slaythespire.wiki.gg/wiki/Mechanics)); Balatro och Dungeon Run har en linjär räcka, åtta antes respektive åtta bossar. Den linjära räckan är billigare att bygga och passar korta sessioner.

### Därför är Hearthstone-striden en designrisk

Hearthstones strid är byggd för två människor. Informella mätningar anger 6–7 minuter och 7–8 turer per spelare i PvP ([Blizzards forum](https://us.forums.blizzard.com/en/hearthstone/t/how-fast-is-standard-answered-with-data/74916)). Flyttad till en run uppstår fem problem (vår bedömning, härledd ur analogierna):

1. **Längden.** Trettio strider à 6–7 minuter blir ungefär tre timmar; åtta strider blir omkring 50 minuter. Nowhere Prophets utvecklare pekar själv ut runs på över en timme som ett misstag.
2. **Döda första turer.** Mana som börjar om från botten varje strid gör tur 1–3 likadana gång på gång.
3. **Osynlig eller svag motståndare.** En AI som spelar kort som en människa blir antingen dum (Cross Blitz) eller fuskar utan att det syns. Genrens norm är i stället synlig avsikt.
4. **Brädövertag som avgör tidigt.** Den som leder på brädet vinner oftast, så striden är avgjord långt innan den är slut.
5. **PvP-regler tappar spänning utan motspelare.** Rogue Mage strök Gwents tre rundor, och spelare skriver att man då "aldrig behöver spara på resurserna".

Monster Train löste längden med "färre strider, var och en längre", ungefär åtta per run ([PC Gamer](https://www.pcgamer.com/monster-train-is-a-deckbuilder-that-tries-to-do-it-all-and-actually-pulls-it-off/)). Inscryption tog bort mana och lät spelaren offra varelser. Wildfrost bytte mana mot nedräkningar. Marvel Snap byggde hela spelet kring matcher på tre minuter ([GDC Vault](https://www.gdcvault.com/play/1029024/)). Ingen succé i genren har behållit Hearthstones stridsform oförändrad.

### Rekommendation: vad twisten ska göra

Twisten ska vara lösningen på problemen ovan, inte en dekoration ovanpå dem. Sex krav i prioritetsordning (vår bedömning):

1. **Den ändrar stridens form**, så att en skärmbild inte kan förväxlas med Hearthstone.
2. **Den kortar strider och runs:** 6–10 strider på 3–4 minuter (4–5 turer), en run på 20–30 minuter och högst 45.
3. **Den ger stark byggstyrning** och belöningar som känns överdrivet kraftfulla.
4. **Fienden är ett synligt maskineri:** skriptade mönster, nedräkningar och boss-krafter i stället för en simulerad människa. "Fuska öppet, tänk inte" är billigare och rättvisare än en smart AI.
5. **Ingen kontostyrka** som låses upp med grind eller pengar i ett betalspel.
6. **Den ryms i en mening och en skärmbild.** "Hearthstone möter Slay the Spire" är en genrebeskrivning, inte en hook. Zukowskis råd är att fokusera på "vad spelaren faktiskt GÖR" ([HTMAG](https://howtomarketagame.com/2022/08/30/4-myths-about-looking-at-the-market-to-determine-what-type-of-game-to-make/)).

Exempel på riktningar att prototypa, inte belagda lösningar: mana eller bräde som delvis följer med mellan striderna så att tur 1 aldrig är tom; fiender som nedräkningsmaskiner på ett delat bräde; en kort planeringsfas följd av automatisk upplösning (autobattler-hybrid); en positionsregel som gör placering till huvudbeslutet. Åren 2025–2026 har genombrotten dessutom ofta kopplat roguelite-motorn till ett spel alla redan kan, som poker, enarmade banditer och brick-breaker (Balatro, CloverPit, Ball x Pit). Hearthstone-vokabulären ger en liknande genväg hos kortspelare, men bara hos dem.

### Så hittas twisten

Mönstret i historikerna är många billiga försök. Wildfrost och Cobalt Core började som pappersprototyper och i Tabletop Simulator ([Game Developer](https://gamedeveloper.com/design/how-cobalt-core-makes-movement-as-exciting-as-fighting-in-its-roguelike-deckbuilder-combat)); Inscryption och Monster Train kom ur jam; Balatros första prototyp saknade jokrar ([Game Developer](https://gamedeveloper.com/business/balatro-dev-gives-look-at-first-prototype-joker-poker)). Thronefalls utvecklare råder att prototypa många idéer och välja efter dragningskraft, inte mekanik ([GMTK](https://gmtk.substack.com/p/how-to-find-amazing-game-ideas)). LocalThunk förstod att Balatro var något särskilt när en vän hade spelat det i 20–40 timmar ([PC Gamer](https://pcgamer.com/games/roguelike/localthunk-had-made-hobby-games-in-the-past-but-realized-balatro-was-something-special-when-a-friend-revealed-he-had-played-it-for-20-30-or-40-hours)).

### Övriga designval

- **Bräde och hand:** 4–5 platser per sida och 4–6 kort i handen på telefon (vår uppskattning utifrån skärmmåtten i avsnitt 8).
- **Skyddsräcken mot orättvis slump:** begränsade pooler tidigt, garantier efter otur och svåra bossar senare i ordningen. Blizzard balanserade Dungeon Run genom att flytta hårda bossar bakåt ([GamesRadar](https://www.gamesradar.com/delving-into-the-design-decisions-behind-the-dungeon-runs-of-hearthstones-kobolds-catacombs/)).
- **Meta-progression:** snabba upplåsningar av nya val, gärna med lite berättelse, vinststatistik per klass och ett val att låsa upp allt. Inga permanenta stat-bonusar.
- **Vinstandel:** 10–25 % på grundnivån för spelare som lär sig är vår arbetshypotes; ingen designer har angett ett mål.
- **Juridik:** regler och mekanik går inte att skydda, men uttryck och utseende gör det. Blizzard vann mot en Hearthstone-klon ([Engadget](https://www.engadget.com/2014/11/11/blizzard-wins-lawsuit-and-shuts-down-hearthstone-clone/)). Undvik Hearthstones kortramar och varumärkesord som "Battlecry" och "Deathrattle". Källorna är sekundära och gäller USA och Kina; svensk och europeisk rätt är inte undersökt.

## 6. Speldesign: så fungerar spelet

**Basförslaget är ett kortspel med strider i Hearthstone-stil där fienden spelar med öppna kort och du kan kapa dem: en strid tar 4–5 turer och en run nio strider på 25–30 minuter.**

Det här är ett konkret förslag att prototypa först, inte en färdigtestad lösning. Arbetsnamnet är Kapare och temat är en platshållare. Alla siffror är startvärden (vår bedömning) som ska justeras i speltester.

### Konceptet i korthet

**I en mening:** du ser fiendens nästa tre kort och kan kapa dem mitt i striden; det du stjäl försvarar dig nu och blir din lek sedan.

Skärmbilden som ska sälja spelet är fiendens kö med tre öppna kort överst, fyra filer i mitten och en Kapa-knapp vid det främsta kortet. Ingen kan förväxla den med Hearthstone.

Tre designpelare styr alla beslut:

1. **Allt fienden gör syns i förväg.** Kön visar tre kort, pilar visar varje anfall och ledarens förmåga räknar ner.
2. **Varje kapning är både försvar och lekbygge.** Det farligaste kortet i kön är ofta också det bästa bytet.
3. **En strid är 4–5 turer och en akt ryms i en bussresa.** En akt tar 8–10 minuter och spelet sparar efter varje drag.

| Problem med Hearthstone-strid i en run | Så löser basförslaget det |
|---|---|
| Striderna blir för långa | Fiendens kö är ändlig: 6–8 kort som spelas 1–2 per tur ger 4–5 turer. |
| Döda första turer | Mana börjar på 3, du drar 2 kort per tur och Kapa ger ett meningsfullt drag redan tur 1. |
| Osynlig eller svag motståndare | Fienden tänker inte, den spelar kön i ordning. Allt den ska göra står på skärmen. |
| Brädövertag avgör tidigt | Striden slutar när kön och brädet är tomma, så ett avgjort läge släpas inte ut. Kön lägger de starkaste korten sist. |
| Ingen spänning utan motspelare | Hjältens liv följer med hela runnen, och manan räcker inte till bygge, försvar och kapning samma tur. |

### Striden: regler och turordning

Striden behåller Hearthstones byggstenar, alltså växande mana, enheter med anfall och liv och en hjälte med liv. Skillnaden är att allt står i fyra filer mot en fiende som spelar en öppen kö. Fyra filer passar telefonens bredd med ungefär 85 punkter per plats.

| Del | Regel och startvärde |
|---|---|
| Bräde | Fyra filer. Varje sida har en plats per fil. |
| Mana | 3 första turen, +1 per tur, högst 8. Oanvänd mana går förlorad. |
| Hand och lek | Startlek 12 kort. Starthand 4, dra 2 per tur, högst 6 i handen. Spelade kort blandas in igen när leken är slut. |
| Hjälten | 40 liv som följer med hela runnen. |
| Fiendens ledare | 12–20 liv i vanliga strider, 25–30 i elitstrider och 45–60 för bossar. |
| Fiendens kö | 6–8 kort i vanliga strider. De tre första syns alltid, och kön visar hur många kort som spelas per tur. |
| Dina anfall | Varje enhet anfaller en gång per tur mot valfri fiendeenhet. Ledaren kan bara anfallas genom en öppen fil, där fiendens plats mittemot är tom. |
| Fiendens anfall | Varje fiendeenhet anfaller rakt fram: enheten mittemot, annars din hjälte. En pil visar mål och skada under hela din tur. |
| Skada | Två enheter som möts skadar varandra samtidigt. |
| Nya enheter | Kan inte anfalla samma tur som de spelas, utom med Snabb. |
| Förflyttning | En gratis förflyttning per tur till en tom plats i grannfilen. |
| Seger | Ledaren når 0 liv, eller kön och fiendens bräde är tomma. |
| Förlust | Hjälten når 0 liv, och runnen är slut. |

En tur går till så här:

1. **Turstart.** Manan fylls på och du drar 2 kort.
2. **Din tur, i valfri ordning.** Spela kort, kapa en gång, flytta en enhet och anfall.
3. **Du avslutar turen.**
4. **Fiendens enheter anfaller** rakt fram enligt pilarna.
5. **Fienden spelar de främsta korten i kön.** En enhet ställs i den fil kortet anger, eller i närmaste lediga. Är alla platser fulla läggs kortet sist i kön.
6. **Ledarens nedräkning tickar** ett steg, och förmågan utlöses vid noll.
7. **Kön fylls på** så att tre kort syns, nya pilar visas och din nästa tur börjar.

Eftersom nya fiendeenheter alltid väntar en tur innan de anfaller, ser du varje anfall en hel tur i förväg. Striden börjar med att fienden spelar sina första kort, så tur 1 har alltid något att svara på.

### Twisten: Kapa

Kapa är hjältens förmåga i alla klasser: för 2 mana tar du det främsta kortet i fiendens kö till din hand. Klasserna ändrar hur förmågan fungerar, men verbet är detsamma.

- **Kostnad:** 2 mana, en gång per tur. Kortet kostar sedan sin vanliga mana att spela.
- **Tunga och låsta kort:** tunga kort kostar 4 att kapa och har en viktikon. Låsta kort går inte att kapa och har en kedja. Bossar har flest låsta kort.
- **Bytesram:** kapade kort får en egen ram och stannar hos dig resten av striden.
- **Behåll ett byte:** efter en vunnen strid väljer du högst ett kapat kort som följer med i leken resten av runnen.
- **Byte-effekter:** vissa fiendekort gör något redan när de kapas, till exempel ”Byte: få 1 mana”.
- **Kortare strid:** varje kapat kort försvinner ur fiendens kö, så striden blir också kortare.

Kapa bär spelet av fyra skäl:

- **Varje tur ställer samma fråga på nytt:** ska manan gå till brädet, till försvaret eller till kön?
- **Byggstyrningen blir större än i genren i övrigt.** Utöver ett av tre klasskort väljer du vilka fiendekort du tar med dig. Kartan visar vilken fiendetyp som väntar, så du kan välja väg efter vad du vill kapa.
- **Samma kort gör två jobb.** Fiendens kort är också spelarens belöningar, vilket ungefär halverar behovet av illustrationer.
- **Fienden förblir billig att bygga.** En kö i fast ordning kräver ingen AI som spelar som en människa.

Två risker ska prövas tidigt. Kapa kan bli för stark eller för självklar; spakarna är kostnaden, gränsen på en gång per tur, tunga och låsta kort och att fiendekort saknar klassynergi. Kön kan också bli förutsägbar; därför blandas den vid stridens start, och poolen av fiendelekar ska vara 3–6 gånger större än det en run visar.

### Skärmen på telefonen

Skärmen läses uppifrån och ned i samma ordning som turen: vad fienden ska spela, vad den anfaller med och vad du kan svara med. I dokumentversionen finns en ritad skiss; zonerna är, uppifrån:

1. **Topprad:** hjältens liv, dukater och var i runnen du är.
2. **Fiendens kö och Kapa:** tre öppna kort; Kapa tar det främsta för 2 mana. Korten visar sin fil, kön hur många kort som spelas per tur.
3. **Fiendens ledare:** liv och förmåga med nedräkning.
4. **Fiendens rad:** pilar och markerade rutor visar vart varje anfall går och hur mycket skada det gör.
5. **Din rad:** fyra filer; en tom plats släpper igenom anfallet.
6. **Hjälte, mana och Avsluta tur:** knappen ligger nere till höger, nära tummen.
7. **Handen:** upp till sex kort. Tryck förstorar, dra spelar och långtryck visar detaljer om allt på brädet.

- **Stående läge först**, byggt för en 6,1-tums telefon på 393 × 852 punkter, med en bredare layout för PC.
- **Fyra platser per sida** ger cirka 85 punkter per plats, väl över tryckytan på 44 punkter.
- **Kort på brädet och i kön visar bara siffror och ikoner.** Ett tryck förstorar kortet med full regeltext.
- **Skilda gester:** tryck granskar, dra spelar eller anfaller, långtryck visar detaljer och en avbrytzon stoppar ett påbörjat drag.
- **Ångra** gäller senaste draget tills ett nytt kort dras eller fienden agerar, så att ett feltryck aldrig kostar en run.
- **Tempo:** animationer i normal eller dubbel hastighet, och ett tryck hoppar över dem.
- **Färg bär aldrig information ensam:** varje anfall visas med både pil och siffra.

### Exempel: en tur

Exemplet visar att varje tur är ett val mellan bräde, försvar och kö, och att rätt svar beror på läget i runnen. Korten finns beskrivna under Klasser, nyckelord och exempelkort.

- **Läge:** akt 1, andra striden, mot Dimpatrullen. Tur 2, du har 4 mana och hjälten har 36 liv.
- **Ditt bräde:** Däcksråtta (1/2) i fil 1.
- **Fiendens bräde:** Dimvakt (2/3, Bred) i fil 2 och Harpunerare (3/1) i fil 4. Ledaren har 14 liv.
- **Pilarna:** båda fiendeenheterna pekar på hjälten, eftersom dina platser i fil 2 och 4 är tomma. Det blir 5 skada om du inget gör.
- **Kön, 2 kort per tur:** Dimkrake (6/6, Tung, fil 1), Signalflagga (fiendens enheter får +1 anfall) och Dimtrål (1/1, fil 3).
- **Handen:** Äntringsgast, Kanonsalva och Däcksråtta.

Däcksråttan i fil 1 kan inte nå ledaren, eftersom Dimvakten är bred och skyddar även fil 1 och 3. Tre rimliga drag finns:

| Drag | Mana | Vad som händer |
|---|---|---|
| A. Försvar | Kanonsalva och Däcksråtta, 3 | Harpuneraren dör och ledaren tar 2 skada genom den öppnade filen. Nya Däcksråttan i fil 2 stoppar Dimvakten men dör, så hjälten tar ingen skada. Dimkraken landar i fiendens tur och dödar första Däcksråttan. |
| B. Kapa det tunga | Kapa Dimkraken och flytta Däcksråttan, 4 | Kraken landar aldrig och blir ditt byte. Däcksråttan flyttas till fil 2 och stoppar Dimvakten men dör. Hjälten tar 3 skada från Harpuneraren och har 33 liv kvar. |
| C. Bygg brädet | Äntringsgast i fil 2 och Däcksråtta i fil 4, 4 | Dimvakten dör mot Äntringsgasten, som överlever med 1 liv. Harpuneraren och nya Däcksråttan dödar varandra. Hjälten tar ingen skada, men Kraken landar ändå och dödar första Däcksråttan. |

Inget drag är rätt i alla lägen. Med 36 liv och långt kvar i runnen är B ofta bäst; med 15 liv är A eller C det. Väljer du B och vinner kan du behålla Dimkraken, som är starkare än nästan allt i startleken.

### Klasser, nyckelord och exempelkort

Varje klass ändrar hur Kapa fungerar, så twisten känns ny med varje klass utan nya grundregler. Demon har två klasser och 1.0 fyra.

| Klass | Spelstil | Så ändrar klassen Kapa | Kommer i |
|---|---|---|---|
| Kaparen | Tempo: anfaller ledaren genom öppna filer | Kapade enheter får Snabb | Demo |
| Siaren | Kontroll: vinner genom att tömma kön | Väljer fritt bland de tre synliga korten, inte bara det främsta | Demo |
| Smeden | Få enheter som byggs starka | Kan smälta in ett kapat kort i en egen enhet, som får kortets anfall och liv | 1.0 |
| Ritualisten | Offrar egna enheter för kraft | Kan betala Kapa med en egen enhet i stället för mana | 1.0 |

Startleken har 12 kort: åtta enkla grundkort och fyra klasskort som visar klassens idé. Demon behöver ungefär 2 × 50 klasskort, 30 neutrala kort och 50 fiendekort, totalt cirka 180. Fiendekorten räknas med eftersom de också är belöningar.

Korten har två typer i demon: enheter, som står kvar på brädet, och order, som verkar en gång. Nyckelorden har egna namn och undviker Hearthstones varumärkesord.

| Nyckelord | Vad det gör |
|---|---|
| Snabb | Kan anfalla samma tur som enheten spelas. |
| Bred | Skyddar även grannfilerna. Anfall som annars skulle gå förbi där träffar den här enheten. |
| Sköld | Första skadan enheten får uteblir. |
| Inträde | Effekt när kortet spelas. |
| Arv | Effekt när enheten dör. |
| Äntra | Effekt när enheten skadar fiendens ledare. |
| Granne | Effekt så länge en egen enhet står i grannfilen. |
| Byte | Effekt när kortet kapas. |
| Tung | Kostar 4 mana att kapa. |
| Låst | Kan inte kapas. |

Exempelkorten nedan används i exemplet ovan. Ett kort skrivs alltid från ägarens håll, så samma kort fungerar för fienden och för dig när du har kapat det.

| Kort | Klass | Mana | Typ | Anfall/liv | Text |
|---|---|---|---|---|---|
| Däcksråtta | Kaparen | 1 | Enhet | 1/2 | Snabb. |
| Kanonsalva | Kaparen | 2 | Order | | 2 skada på en enhet. Är filen sedan öppen tar ledaren 2 skada. |
| Äntringsgast | Kaparen | 3 | Enhet | 3/3 | Äntra: nästa Kapa denna strid kostar 0. |
| Kaparkapten Vrede | Kaparen | 5 | Enhet | 4/5 | Inträde: dina kapade enheter får +1/+1. |
| Skjut upp | Siaren | 1 | Order | | Lägg det främsta kortet i kön sist. Dra ett kort. |
| Tidvattenläsare | Siaren | 2 | Enhet | 1/4 | Inträde: se fem kort i kön denna tur. |
| Spegelbild | Siaren | 4 | Order | | Lägg en kopia av det främsta kortet i kön i din hand. Kopian kostar 2 mindre. |
| Hamnvakt | Neutral | 3 | Enhet | 2/5 | Bred. |
| Dimvakt | Fiende | 2 | Enhet | 2/3 | Bred. Byte: få 1 mana. |
| Harpunerare | Fiende | 2 | Enhet | 3/1 | |
| Signalflagga | Fiende | 2 | Order | | Dina enheter på brädet får +1 anfall. |
| Dimkrake | Fiende | 6 | Enhet | 6/6 | Tung. Inträde: 2 skada på enheten mittemot. |
| Fyrljus | Boss | | Order | | Låst. Markera en fil; nästa tur tar det som står där 5 skada. |

### Fiender och bossar

Fienden är ett synligt maskineri: en ledare med liv, en öppen kö och en förmåga med nedräkning. Svårare fiender får fler kort, fler regler och fler låsta kort, aldrig en smartare AI.

| Typ | Ledarens liv | Kö | Kort per tur | Särdrag |
|---|---|---|---|---|
| Vanlig strid | 12–20 | 6–8 kort i två band | 1–2 | En ledarförmåga med nedräkning |
| Elitstrid | 25–30 | 9–11 kort i tre band | 2 | En regel som böjer striden, till exempel att nya fiendeenheter har Sköld |
| Boss | 45–60 | 12–14 kort, fylls på i fas 2 | 2 | Två faser, flera låsta kort och en bossförmåga som varnar en tur i förväg |

Kön blandas inom sina band: tidiga kort först och starkare kort längre bak. Ordningen varierar alltså mellan försök, men kurvan i striden är densamma.

**Exempel på vanlig strid, Dimpatrullen (akt 1).** Ledaren har 14 liv och kön sju kort. De fyra tidiga är två Dimvakter, en Dimtrål och en Harpunerare; de tre sena är Dimkrake, Signalflagga och Dimtrål. Ledarförmågan ställer var tredje tur en Dimtrål i första lediga fil.

**Exempel på boss, Fyrvaktaren (akt 1).** Fyrvaktaren har 50 liv och en kö på 12 kort. Var tredje tur spelar den det låsta kortet Fyrljus, som markerar en fil inför nästa tur. Du hinner flytta undan eller offra en enhet. Vid 25 liv börjar fas 2: sex nya kort blandas in, två av dem låsta, och Fyrljus markerar två filer. Eftersom kön fylls på måste bossen besegras genom att dess liv når noll.

Demon behöver tre fiendefraktioner med 15–20 kort var. Varje akt blandar två av dem, och kartan visar vilken som väntar vid varje strid. En run möter bara en av aktens två eller tre bossar, vilket ger 6–9 bossar totalt.

### Run-struktur och belöningar

En run är tre akter på 8–10 minuter var, och varje akt har fyra steg:

1. **Strid.**
2. **Välj en:** händelse eller hamn.
3. **Välj en:** vanlig strid eller elitstrid.
4. **Boss.** Efter varje boss läker hjälten 15 liv och väljer en sällsynt relik.

Det ger tre strider per akt och nio per run. Efter runnen, vid seger eller förlust, kommer nya kort i loggboken, upplåsningar och nästa stormnivå. Kartan visar fiendens fraktion vid varje strid, och en avslutad akt är en naturlig paus.

| Efter | Belöning |
|---|---|
| Vanlig strid | Välj 1 av 3 klasskort eller hoppa över, behåll högst ett byte och få 15–25 dukater |
| Elitstrid | Som vanlig strid, plus 1 av 2 reliker och 35–45 dukater |
| Boss | 1 av 3 sällsynta reliker, 15 liv tillbaka och 60 dukater |
| Händelse | Ett val med pris och vinst, till exempel 6 liv mot ett sällsynt kort |
| Hamn | Köp kort för 40–90 dukater eller en relik för 120–180, ta bort ett kort för 60, eller vila och läk 12 liv |

Reliker böjer reglerna resten av runnen. Några exempel:

- **Änterhake:** första kapningen varje strid kostar 0.
- **Kikare:** du ser fyra kort i kön i stället för tre.
- **Tjuvhandske:** kapade enheter får +1/+1.
- **Saltad skorpa:** läk 3 liv efter varje vunnen strid.
- **Barlast, från boss:** +1 mana varje tur, men du kan inte kapa första turen.

### Meta-progression och omspelbarhet

Omspelningsvärdet kommer från variation och nya val, aldrig från permanent styrka. Varje run blir olika genom fyra lager: klassen, vilka fraktioner kartan blandar, vilka byten du tar och vilka reliker du hittar.

- **Loggboken:** en samling av alla fiendekort du någon gång har kapat. Varje nytt kort i loggboken kan sedan dyka upp som belöning, så samlandet ger fler val men aldrig mer styrka.
- **Klasser låses upp genom spel:** Siaren efter första vunna bossen eller tredje runnen, det som kommer först.
- **Stormnivåer:** första vinsten låser upp nivå 1. Varje nivå lägger till en regel, till exempel att ledarna får 3 liv extra eller att kön spelar ett extra kort första turen. Demon har 10 nivåer och 1.0 har 20.
- **Statistik och genväg:** vinster per klass och nivå, och ett val i inställningarna som låser upp allt direkt.
- **Senare:** en daglig run med samma frö för alla och en topplista. Underlaget visar inte att dagliga utmaningar ger intäkter, så de kan vänta till efter 1.0.

### Så testas förslaget

Kapa prövas på papper i fas 1 och som gråbox i fas 2, sida vid sida med två alternativa twistar, innan grafik och innehåll byggs. Pappersprototypen behöver 40 kort för Kaparen, två fiendelekar och Fyrvaktaren; kön läggs ut med riktiga kort och pilarna med markörer.

| Mått | Mål | Varför |
|---|---|---|
| Stridens längd i gråboxen | Median under 4 minuter | Grinden efter fas 2 |
| Runnens längd | Under 30 minuter | Grinden efter fas 2 |
| Vinnande byggen | Minst tre olika | Grinden efter fas 2 |
| Kapa används | I ungefär hälften av turerna, inte i alla (vår bedömning) | Visar att valet är verkligt och inte självklart |
| Byten som behålls | I minst hälften av vunna strider (vår bedömning) | Visar att bytena bär byggstyrningen |
| Twisten i en mening | Testare förklarar spelet utan hjälp | Grinden efter fas 1 |
| Spela igen | Fem utomstående testare vill spela igen | Grinden efter fas 1 |

Två alternativ ur kärndesignens lista testas mot Kapa:

- **Följet stannar kvar:** dina enheter står kvar på brädet mellan striderna och tar skada på vägen. Det löser döda första turer bäst, men en dålig strid kan förstöra hela runnen, som i Nowhere Prophet.
- **Planera och lös:** båda sidor lägger sina drag och turen löses sedan automatiskt, som i en autobattler. Det passar korta mobilpass men ger mindre av känslan att själv välja anfall.

Om Kapa missar grindarna och ett alternativ klarar dem byts twisten före fas 3. Filerna, den öppna kön och run-strukturen kan behållas med alla tre.

## 7. Innehållsmängd

**Lansera smalt men djupt: två klasser och 150–180 kort räcker för en offentlig demo eller early access om varje kort har en egen roll, medan 1.0 behöver ungefär 250–350 kort och tre till fyra klasser.**

### Vad referensspelen innehåller (belagt)

| Spel | Innehåll |
|---|---|
| Slay the Spire | 350+ kort, 200+ föremål, 50+ möten, 50+ händelser enligt butikssidan; early access startade med 2 karaktärer |
| Monster Train | 5 klaner, 200–220 kort, 88 artefakter, 25 Covenant-nivåer ([wiki](https://monster-train.fandom.com/wiki/Monster_Train_Wiki)) |
| Balatro | 150 jokrar, 15 lekar × 8 insatsnivåer |
| Wildfrost | Ca 160 kort, 3 stammar |
| Hearthstone Dungeon Run | 48 bossar för 8 platser per run, startlek på 10 kort |
| Pirates Outlaws 2 (early access) | 250+ kort, 80+ reliker, 9 bossar; mål ca 700 kort |
| Dawncaster | 1 100+ kort, 7 klasser efter fem års expansioner |

### Minsta rimliga innehåll per fas (vår modell)

| Fas | Klasser | Kort | Reliker | Strider per run | Fiendemöten | Bossar | Händelser | Svårighetsnivåer |
|---|---|---|---|---|---|---|---|---|
| Prototyp | 1 | 40–60 | 15–20 | 5–6 | 8–10 | 1–2 | – | – |
| Offentlig demo eller early access | 2 | 150–180 | 40–60 | 8–10 | 25–35 | 6–9 | 15–25 | 5–10 |
| 1.0 | 3–4 | 250–350 | 90–150 | 8–10 | Växande | Växande | Växande | 15–20 |
| Per expansion | +1 | 80–160 | – | – | – | – | – | – |

Fyra principer styr hur mycket som behövs.

- **Poolen ska vara 3–6 gånger större än det som syns i en run.** Dungeon Runs 48 bossar för åtta platser är riktmärket.
- **Fiender och händelser är den knappa resursen.** Spelarnas klagomål på upprepning kommer efter allt från 5 till hundratals timmar och gäller oftast fiender.
- **Varje kort ska ha en egen roll.** Mega Crit följer hur ofta ett kort väljs när det erbjuds och hur ofta det finns i vinnande lekar ([Game Developer](https://gamedeveloper.com/design/how-i-slay-the-spire-i-s-devs-use-data-to-balance-their-roguelike-deckbuilder)). För Slay the Spire 2 övervägdes 100–200 kortidéer per karaktär för att få fram omkring 60 ([PC Gamer](https://www.pcgamer.com/games/card-games/its-kind-of-like-youre-a-butcher-hundreds-of-slay-the-spire-2-card-ideas-were-cut-during-development-in-an-incredibly-destructive-process)). Räkna med att stryka mer än du behåller.
- **Återanvänd.** I ett spel med varelser på brädet kan fiendens varelser hämtas ur spelarens kortpool, vilket ungefär halverar illustrationsbehovet (vår bedömning).

## 8. Grafik, ljud och UX för mobil

**"Mobilgrafik" betyder läsbarhet och respons, inte dyr illustration: bestäm skärmorientering först, bygg för tryckytor på 44 punkter och lägg pengarna på gränssnitt och återkoppling i stället för animerade figurer.**

### Läsbarhet slår detaljrikedom

Slay the Spires grafik har kallats "rudimentär" och "osammanhängande" av spelare utan att det hindrade spelet. Wildfrost fick 9/10 för "klara färger, lättläst gränssnitt och enkla animationer" ([Pocket Tactics](https://www.pockettactics.com/wildfrost/review)). De portar som hyllas är ombyggda för touch: Balatro kallas "en nästan perfekt mobilport" ([Engadget](https://www.engadget.com/gaming/balatro-is-an-almost-perfect-mobile-port-163050971.html)) och Wildfrost "känns som ett mobilspel från grunden" ([TouchArcade](https://toucharcade.com/2024/04/15/wildfrost-mobile-review-iphone-15-pro-120fps-ipad-free-download-deckbuilder-roguelike-demo/)).

### Mått att designa efter

Apples riktlinjer (lästa direkt) anger tryckytor på minst 44 × 44 punkter, 28 punkter som golv för sekundära kontroller, 17 punkter som standardtext och 11 som minimum, samt kontrast 4,5:1 och information som inte bärs av färg ensam ([Game controls](https://developer.apple.com/design/human-interface-guidelines/game-controls), [Typography](https://developer.apple.com/design/human-interface-guidelines/typography), [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)). Android anger 48 × 48 dp.

Vår räkning på en 6,1-tums iPhone (393 × 852 punkter): i stående läge ger sju brädplatser omkring 51 punkter var, vilket är för smått, medan fem platser ger omkring 70 punkter. Regeltext går inte att läsa på ett kort i handen. Visa kostnad, attack, hälsa och ikoner, och låt ett tryck förstora kortet. Skilj gesten för att granska från gesten för att spela, och ge ångra för feltryck: i Wildfrost kan "ett enda feltryck" avsluta en run på över 30 minuter.

**Orientering.** Balatros vanligaste önskemål i App Store är stående läge, och spelare skriver att liggande spel "kräver två händer" ([ResetEra](https://www.resetera.com/threads/balatro-is-coming-to-mobile-releasing-september-26th-ios-arcade-android.972891/page-4)). Vår rekommendation är stående läge med 4–5 brädplatser per sida som grunddesign och en bredare layout för PC. Beslutet måste tas innan någon UI-grafik beställs.

### Omfattning och pris

Förslag på grafikpaket vid släpp (vår modell): 100–150 unika kortillustrationer, 6–12 kortramar, 2 hjältar, 20–30 fiender varav 3–5 bossar, 50–80 relikikoner, 30–60 nyckelords- och statusikoner, 3–4 bakgrunder, 12–15 skärmar och 15–30 återanvändbara effekter. Varelser på brädet visas som beskurna kortbilder.

| Post | Styckpris (leverantörsuppgifter) | Räkneexempel (vår modell) |
|---|---|---|
| Kortillustration | 10–35 USD på marknadsplats, ca 200 USD från art house, 300–500 USD professionell ([Fiverr](https://fiverr.com/wilustrador/create-illustrations-for-your-card-game), [Global Spiritual Studies](https://globalspiritualstudies.com/cost-to-make-a-tarot-deck/)) | 140 kort: 1 400–4 900 USD eller 28 000–70 000 USD |
| UI-design | 250–900 USD per skärm ([H. Idris](https://h-idris.com/blog/game-ui-ux-design-cost.html)) | 10–15 skärmar: 2 500–8 000 USD |
| Musik | 150–1 000 USD per minut, median ca 407 USD ([Ninichi](https://ninichimusic.com/blog/understanding-how-much-an-indie-game-music-composer-costs), [Twine](https://www.twine.net/blog/video-game-music-cost-guide/)) | 30 minuter: 4 500–15 000 USD |
| Effekter (VFX) | 80–400 USD styck ([Sunstrike](https://sunstrikestudios.com/en/blog/vfx-for-games/)) | 15–40 effekter: 1 200–16 000 USD |
| Ljudeffekter | 20–100 USD styck ([ElevenLabs](https://elevenlabs.io/blog/how-much-do-video-game-sound-effects-cost)) | 100 egna: 2 000–5 000 USD; färdiga paket några hundra euro |
| Spine-animation | 2 500–7 000 USD per figur med full uppsättning ([Innovecs](https://www.innovecsgames.com/blog/2d-animation-cost/)) | 50 animerade varelser: 125 000–350 000 USD, alltså nej |
| Trailer | 500–3 000 USD enkel, 5 000–15 000 USD gameplay ([DEV](https://dev.to/aplusgamesstudio/game-trailer-cost-gameplay-cinematic-and-store-video-33i8)) | Egen trailer med gratisverktyg är gångbart |

Nästan alla priser kommer från leverantörer med eget intresse och är inte avstämda mot en verklig kortspelsbudget. Begär offerter innan budgeten låses.

### Generativ AI, prestanda och språk

- **Ingen AI-genererad grafik i spelet eller på butikssidan.** 85 % av tillfrågade spelare är negativa ([Quantic Foundry](https://quanticfoundry.com/2025/12/18/gen-ai/)), ett kortspel avlistades efter recensioner om "AI slop" ([tbreak](https://tbreak.com/indie-game-hardest-delisted-steam-ai-art-ethics/)) och Steams deklarationskrav gäller allt spelaren ser, men inte kodverktyg ([PC Gamer](https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/)). Ärlig platshållargrafik försvaras av Slay the Spire 2:s ledning.
- **Prestanda:** håll appen under ungefär 200 MB, leverera kortbilder i cirka 512 pixlar, sikta på 60 bilder per sekund med ett sparläge på 30. Värme och batteri är återkommande klagomål mot Balatro och Wildfrost på mobil.
- **Språk:** förenklad kinesiska är ungefär lika stort som engelska bland Steams användare (33,7 % mot 33,5 % år 2024, [uhiyama-lab](https://uhiyama-lab.com/en/blog/gamedev/steam-game-localization-language/)). Bygg kortmallar som tål långa strängar och CJK-tecken från början.

## 9. Teknik

**Välj Godot 4.8 med GDScript och lägg reglerna i en deterministisk kärna utan gränssnitt; det är arkitekturen, mer än motorn, som avgör om spelet går att balansera, spara och porta.**

### Motorval

| Motor | Talar för | Talar emot | Bedömning |
|---|---|---|---|
| Godot 4.8 med GDScript | Gratis och MIT-licensierad; version 4.8 släpptes 10 december 2026; omkring 49 % av Godot-utvecklarna siktar på mobil, stiftelsen underhåller betalningsplugin och två mobilsläpp i december 2025 gick från 4 % till under 1 % kraschfrekvens ([Godot](https://godotengine.org/article/godot-mobile-update-apr-2026/)); Slay the Spire 2 är byggt i Godot ([Godot showcase](https://godotengine.org/showcase/slay-the-spire-2/)); Luck be a Landlord ges ut på iOS, Android och dator från en kodbas | Ingen långtidsversion, ny delversion ungefär var sjätte månad; **C# på Android och iOS är fortfarande "experimentellt"** ([Godot-dokumentationen](https://github.com/godotengine/godot-docs/blob/4.8/tutorials/scripting/c_sharp/index.rst)); StoreKit 2-pluginets API "är inte stabilt"; iOS-export kräver Mac och Xcode | Rekommenderas |
| Unity 6 | Längst meritlista för kortspel på mobil: Marvel Snap, Legends of Runeterra, Monster Train, Wildfrost; Personal är gratis upp till 200 000 USD i intäkter eller finansiering ([Unity](https://unity.com/products/pricing-updates)) | Pro kostar omkring 2 310 USD per plats och år; förtroenderisk efter Runtime Fee 2023; Mega Crit skrotade två års Unity-arbete ([PC Gamer](https://pcgamer.com/games/card-games/slay-the-spire-2-ditched-unity-for-open-source-engine-godot-after-2-years-of-development)) | Säkert alternativ |
| LÖVE | Enkelt ramverk för 2D | Senaste stabila version är 11.5 från december 2023, vilket är en risk mot butikernas tekniska krav | Avrådes för mobil |
| Webbteknik (Phaser eller PixiJS med Capacitor) | Snabb start | Vampire Survivors byggdes om från Phaser till Unity ([GamingOnLinux](https://www.gamingonlinux.com/2023/07/vampire-survivors-switching-to-new-game-engine-on-august-17)) | Avrådes |

**Rekommendation:** Godot 4.8 med GDScript. Slay the Spire 2 använder Godot med C#, men bara på dator, så för mobil är GDScript den väg som stöds. Kan du redan Unity väl är det ett fullgott val. I båda fallen ska regelkärnan inte bero på motorn.

### Arkitektur som håller

- **Regelkärna utan gränssnitt.** Kommandon går in, händelser kommer ut. Slay the Spire 2 är uppbyggt av modeller, kommandon och livscykelkrokar ([moddingwiki](https://github.com/Alchyr/ModTemplate-StS2/wiki/Modding-Basics)).
- **Animation i en egen kö.** Logiken räknar klart först, sedan spelas resultatet upp ([Game Developer](https://gamedeveloper.com/programming/animation-subsystem)). Det gör hastighetsval och "hoppa över" nästan gratis.
- **Kort som data**, inte som kod per kort, och en uttalad kö för utlösta effekter. Ordningen på effekter när flera varelser står på brädet är det svåraste regelproblemet i just den här designen.
- **Slump med sparade frön och sparning efter varje kommando.** Operativsystemet kan döda appen när som helst, och iOS ger omkring fem sekunder vid nedtoning ([Godot-dokumentationen](https://github.com/godotengine/godot-docs/blob/4.8/tutorials/inputs/handling_quit_requests.rst)). Skriv atomärt och versionsmärk sparfilen.
- **Botsimulering utan grafik.** En fristående Slay the Spire-simulator kör en miljon partier på fem sekunder ([sts_lightspeed](https://github.com/gamerpuppy/sts_lightspeed)). Samma kärna ger telemetri för balans.

### Drift, butikskrav och AI-verktyg

Spelet behöver ingen egen server. Offline-spel är ett säljargument i recensioner av Dawncaster, och krav på uppkoppling är ett klagomål mot Night of the Full Moon. Analys, kraschrapporter och fjärrkonfiguration finns gratis hos [Firebase](https://firebase.google.com/pricing) och [GameAnalytics](https://www.gameanalytics.com/pricing). Vår modell ger 0–25 USD i månaden vid 10 000 aktiva spelare.

Google kräver API-nivå 36 sedan 31 augusti 2026 och stöd för 16 KB minnessidor. Nya personliga Play-konton måste köra ett slutet test med minst 12 testare i 14 dagar före släpp ([Play Console Help](https://support.google.com/googleplay/android-developer/answer/14151465)). TestFlight tillåter 10 000 externa testare.

AI-kodverktyg går inte att budgetera som tidsvinst. METR:s kontrollerade studie fann att erfarna utvecklare blev 19 % långsammare med verktygen från början av 2025 samtidigt som de trodde sig vara 20 % snabbare ([arXiv](https://arxiv.org/pdf/2507.09089)). METR kallade i februari 2026 resultatet föråldrat och bedömde att vinster är troliga men omätta. Inget kommersiellt kortspel som till största delen byggts med AI är dokumenterat.

## 10. Team, tid och budget

**Arbetstid är budgeten: räkna med 2–4 personår för en soloutvecklare och 4–12 personår för ett litet team, och behandla alla totalsummor som vår modell eftersom inget jämförbart spel har en offentlig budget.**

### Belagda byggstenar

- **Utvecklingstider:** se tabellen i avsnitt 2. Till dem kommer Vault of the Void (solo, över fyra år, 100 000+ sålda, [Games Press](https://gamespress.com/Cleanse-The-Corruption-in-Roguelike-Deckbuilder-Vault-of-the-Void-Rele)), Peglin (fyra personer till early access), Nowhere Prophet (omkring fem år, i huvudsak solo) och Hearthstone (15 personer fram till sen beta, omkring sex år).
- **Förlagsförskott:** medianen i över 100 avtal 2017–2025 är 300 000 USD och medelvärdet 674 861 USD; utvecklaren behåller i median 50 % av intäkterna och rättigheterna i 96,4 % av fallen ([GameDev Reports](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in)).
- **Svensk arbetskostnad:** arbetsgivaravgiften är 31,42 % år 2026 (bekräftat, [Skatteverket](https://www.skatteverket.se/arbetsgivaravgifter)). Medianlönen för spelutvecklare anges till 52 300 kronor i månaden av en lönesajt som hänvisar till SCB ([Asta Agency](https://www.astaagency.se/verktyg/lonekoll/spelutvecklare)). Det ger omkring 68 700 kronor per månad före pension och omkostnader. Lönesiffran är en andrahandsuppgift och bör stämmas av mot SCB.
- **Branschens egen bild:** utvecklare beskriver löner som den helt dominerande kostnaden ([GamesRadar](https://www.gamesradar.com/games/most-players-have-no-idea-how-much-games-cost-to-make-and-everythings-more-expensive-than-people-think-devs-say-as-indie-hits-like-balatro-are-the-exception)).

### Tre scenarier

B = belagt i källor. M = vår modell. Planeringssiffran 70 000–80 000 kronor per utvecklarmånad är vår, byggd på de belagda byggstenarna ovan.

| | A. Solo eller deltid | B. Team på 2–4 personer | C. Studio på 8–15 personer |
|---|---|---|---|
| Analogier (B) | Balatro, Vault of the Void, Slice & Dice | Slay the Spire, Wildfrost, Cobalt Core, Peglin, Dawncaster | Hearthstone, Shiny Shoe, Second Dinner (30 miljoner USD i kapital) |
| Kalendertid till 1.0 (M, förankrad i B) | 2,5–4 år eller mer; deltid är långsammare än analogierna | 2–3,5 år | 2–3 år plus förproduktion |
| Arbetsinsats (M) | 2–4 personår | 48–144 personmånader | 190–540 personmånader |
| Arbetskostnad i Sverige (M) | Obetald; alternativkostnad ca 1,7–3,8 miljoner kronor | 3,4–11,5 miljoner kronor; tre personer i 24 månader ca 4,9 miljoner | 13–37 miljoner kronor, bara lön och arbetsgivaravgift |
| Arbetskostnad med förlagsförskott som måttstock (M) | – | 200 000–1,35 miljoner USD | 0,8–5,1 miljoner USD |
| Externa utlägg (M på leverantörspriser) | Ca 18 000–100 000 USD | Ca 60 000–230 000 USD | Ca 150 000–450 000 USD |
| Största kostnadsdrivare | Egen tid; kort- och UI-grafik; antal språk | Personer × månader; längden på early access; portar | Personer × månader; allt som liknar flerspelarläge eller live-drift |
| Typisk finansiering i analogierna (B) | Sparpengar och anställning; förlag sent | Sparpengar, förlagsförskott, crowdfunding | Förlag eller investerare |

De externa utläggen består av illustration, UI, effekter, ljud, musik, trailer, varumärke, testning och lokalisering enligt prislistan i avsnitt 8. Lokalisering kostar 0,10–0,18 USD per ord ([Voxbooster](https://voxbooster.com/blog/game-localization-statistics-2026)); med 10 000–30 000 ord och 5–10 språk blir det 5 000–54 000 USD. Extern testning och en genomgång mot butikskraven kostar 4 500–15 000 USD ([GameDevOutsourcing](https://www.gamedevoutsourcing.com/blog/game-qa-outsourcing-cost)). Spannet i scenario A styrs nästan helt av illustrationsnivå och antal språk.

**Scenario C stöds inte av genrens egna exempel som förstaprojekt.** Studiorna i den storleken är etablerade eller har tiotals miljoner dollar i ryggen, och Legends of Runeterra visar att kortspel på den kostnadsnivån kan gå back. Den vanligaste framgångsvägen i underlaget är en blandning av A och B: en eller två personer finansierar sig själva fram till en offentlig demo och tar sedan in förlag eller medarbetare för grafik, portar och språk.

### Rimlighetskontroll mot intäkter

En tumregel i underlaget är att 1 000 Steam-recensioner motsvarar omkring 150 000 USD i bruttointäkt, och ungefär ett spel av tjugo i genren når dit. Med en grov omräkning på tio kronor per dollar (vårt antagande, ingen aktuell kurs) är det runt 1,5 miljoner kronor före plattformsavgift och skatt. Scenario B på 4,9 miljoner kronor kräver alltså ett utfall klart över den nivån, medan scenario A kan gå runt på utlägg redan där om egen tid inte räknas. En blogg med svag metodredovisning anger att ett medianspel på Steam kostar 30 000–60 000 USD inklusive alternativkostnad och drar in 5 000–15 000 USD ([Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-game-development-costs)).

### Svensk finansiering

- **Inget nationellt produktionsstöd för spel finns.** Kulturrådet har inga spelstöd enligt riksdagens kunskapsöversikt ([Riksdagen](https://www.riksdagen.se/sv/dokument-och-lagar/dokument/rapport-fran-riksdagen/kunskapsoversikt-om-dataspel-och-bradspel_hd0wrfr6/html/)).
- **Vinnova Innovativa startups:** upp till 500 000 kronor enligt sekundära källor, kräver aktiebolag ([Vinnova](https://www.vinnova.se/en/calls-for-proposals/innovative-startups/innovative-startups-2026)). Det motsvarar ungefär sju personmånader.
- **Almi:** innovationslån på 50 000–500 000 kronor ([Almi](https://www.almi.se/en/loan/innovation-loan/frequently-asked-questions-about-innovation-loan/how-much-can-i-borrow/)); mikrolån upp till 200 000 kronor med 10 % personlig borgen.
- **Inkubatorer:** Sweden Game Arena i Skövde, Arctic Game, East Sweden Game och Game Habitat DevHub i Malmö ger coachning och arbetsplats; kontanta medel är inte belagda ([Sweden Game Arena](https://swedengamearena.com/en/us/establish/)).
- **Creative Europe MEDIA:** högst 200 000 euro och 60 % finansieringsgrad, sista dag 2 februari 2027. Koordinatorn måste ha gett ut ett spel kommersiellt sedan 1 januari 2024 och stödet gäller berättande spel, så en förstagångsutvecklare kan inte söka ensam ([Filminstitutet](https://www.filminstitutet.se/sv/sok-stod/kreativa-europa/vara-stod-utlysningar-och-deadlines/innehallskluster/stod-till-utveckling-av-dataspel-och-immersivt-innehall/)).
- **Crowdfunding och plattformsavtal:** digitala deckbuilders drar typiskt in några tusen till omkring 70 000 USD på Kickstarter ([ICO Partners](https://medium.com/icopartners/kickstarter-and-video-games-in-2025-90f15c2fd7bd)); Backpack Heros 223 000 USD är undantaget. Apple Arcade, Netflix och Game Pass är i praktiken stängda för okända utvecklare. Räkna med noll därifrån.
- **Bolagsform:** aktiebolag kräver 25 000 kronor i aktiekapital. Butikerna behandlas som utländsk företagskund, så ingen svensk moms faktureras på butiksförsäljning enligt svenska redovisningskällor; någon aktuell sida från Skatteverket hämtades inte.

## 11. Affärsmodell och monetisering

**Sälj spelet en gång: premium på Steam och gratis nedladdning med en enda upplåsning (eller ren premium) på mobil, med betald expansion senare; free-to-play kräver live-drift och annonsköp som ett litet team inte kan bära.**

| Modell | Exempel | Talar för | Talar emot | Bedömning |
|---|---|---|---|---|
| Premium | Balatro och Slay the Spire 9,99 USD på mobil; Krumit's Tale 6,99 USD | Enkel; engångsköp utan annonser är det mobilspelare berömmer oftast (9 källor) | Hög tröskel för ett okänt namn | Ja på Steam; alternativ på mobil |
| Gratis att prova, en upplåsning | Wildfrost (6,99 USD efter första bossen), Slice & Dice (12 nivåer gratis, omkring 4,7 i betyg) | Demon är inbyggd; upplåsningen valideras av butiken | Konverteringsgraden är okänd | Rekommenderas på mobil, bekräftas i soft launch |
| Premium plus betalda expansioner | Dawncaster | Förlänger intäkten utan att sälja styrka | Blir "betalvägg" om summan växer; Night of the Full Moon kritiseras för DLC på över 100 USD | Ja, efter släpp |
| Free-to-play med valutor eller annonser | Marvel Snap, Card Guardians | – | Installationskostnad 3,50–10 USD på iOS för strategi ([Admiral Media](https://admiral.media/mobile-game-marketing-benchmarks/)); Marvel Snap föll från 116,7 till ca 26 miljoner USD per år (uppskattning); "pay to win"-recensioner | Nej |

**Pris.** Mobil ligger på 4,99–9,99 USD. Monster Train sänktes på iOS från 9,99 till 5,99 USD. Steam ligger på 12,99–19,99 USD. Vårt förslag är 12,99–14,99 USD på Steam och 6,99 USD som upplåsning på mobil. The Bazaar visar risken åt andra hållet: en lansering för 39,99 USD gav bakslag och spelet blev gratis igen ([PCGamesN](https://www.pcgamesn.com/the-bazaar/steam-launch-monetization-changes)).

**Butiksavgifter i slutet av 2026.** Google Play tar 10 % i serviceavgift på den första miljonen dollar per år plus 5 % när Plays betalning används, alltså 15 % ([Android Developers Blog](https://android-developers.googleblog.com/2026/06/play-expanded-billing.html)). Apples Small Business Program tar 15 % ([Apple](https://developer.apple.com/app-store/small-business-program/)); nya EU-villkor gäller sedan 1 oktober 2026 ([Apple Newsroom](https://www.apple.com/newsroom/2026/08/apple-announces-changes-for-apps-in-the-european-union/)). Planera med 15 % i båda butikerna: ungefär 8,49 USD kvar av 9,99 och 5,94 av 6,99. Avgiftsuppgifterna bygger på söksammanfattningar av plattformarnas egna sidor; kontrollera dem mot originalen före prissättning. Steams andel är inte verifierad i underlaget.

**Konvertering är den stora okända.** Ingen siffra finns för upplåsningsköp i genren. Äldre fall anger 2,3 % (Ionage) och 0,5 % (Monkey Drum); förlaget Playdigious har sett både lyckade och svaga utfall ([MobileGamer.biz](https://mobilegamer.biz/how-to-launch-a-premium-game-on-mobile/)). Vår planeringssiffra är 1–4 % för kall trafik. Räkneexempel: 100 000 nedladdningar × 2,3–3,7 % × 5,94 USD ger omkring 13 700–22 000 USD. Trafik som kommer via ett Steam-rykte konverterar sannolikt bättre, men det är inte belagt.

**Expansioner.** Monster Train 2:s DLC för 9,99 USD nådde över 21 % köpandel och CloverPits omkring 8 %; normalfallet är låga ensiffriga procent ([Alinea](https://alineaanalytics.substack.com/p/steam-dlc-data-high-attach-rates)). En expansion vid månad 6–12 till ungefär halva grundpriset är mönstret. Spelare förväntar sig inte att ett köp gäller på båda plattformarna, men de efterfrågar ofta gemensamma sparfiler. Balatros skapare avstår helt från mikrotransaktioner ([PC Gamer](https://www.pcgamer.com/games/card-games/balatro-doesnt-have-microtransactions-for-a-very-good-reason-it-makes-me-want-to-put-my-computer-in-the-dishwasher-and-set-it-to-pots-and-pans-localthunk-says)).

## 12. Lansering, marknadsföring och community

**Gå via Steam först, eftersom demo, festivaler och wishlists är gratis upptäcktskanaler som mobilbutikerna saknar, men designa för telefon från dag ett och släpp mobilversionen tätt inpå.**

### Steam: wishlists, demo och festivaler

- **Wishlists ger ungefär 0,15–0,22 köp var den första tiden.** Medianen för spel 2023–2025 är 0,22 exemplar per wishlist första månaden ([GameDev Reports](https://gamedevreports.substack.com/p/how-to-market-a-game-steam-wishlists)); GameDiscoverCo anger 0,15 första veckan. Konverteringstalen är analystjänsters medianer, lästa via söksammanfattningar. Tiotusen wishlists ger alltså 1 500–2 200 exemplar, omkring 19 000–29 000 USD brutto vid 12,99 USD (vårt räkneexempel). För 250 000 USD eller mer behövs 30 000–50 000 ([Presskit.gg](https://presskit.gg/field-guides/how-many-wishlists-to-launch)).
- **Next Fest belönar dem som redan har publik.** I februari 2026 var medianen 806 nya wishlists, 70:e percentilen 1 839 och 95:e percentilen 13 461. Antalet wishlists före festivalen samvarierar starkt med utfallet (r = 0,825), och en demo som legat ute i månader gav ungefär 2,5 gånger medianen ([HTMAG](https://howtomarketagame.com/2026/04/13/making-sense-of-the-february-2026-steam-next-fest/)).
- **Demon är marknadsföringen.** CloverPit fick 100 000 wishlists på en vecka efter en demo i en showcase, utan betald reklam ([GameDiscoverCo](https://newsletter.gamediscover.co/p/how-cloverpit-added-100k-steam-wishlists)). Balatro gick från under 50 wishlists i maj 2023 till 28 661 i juli efter en Northernlion-ström, och 208 401 vid släpp ([Push to Talk](https://www.pushtotalk.gg/p/the-word-of-mouth-magic-behind-balatro)).
- **Kreatörer är ett lotteri med låg träffgrad.** Northernlion förekommer i varje dokumenterat genombrott. Ett utskick till 120 kreatörer gav tre videor ([r/gamedev via spegling](https://axebps-redlib.hf.space/r/gamedev/comments/1jv9qpy/demo_launch_4800_5900_wishlists_100_content)). Balatros förlag hittade spelet genom en anställd som gick igenom alla nya Steam-släpp varje dag ([PC Gamer](https://pcgamer.com/games/card-games/balatro-publisher-playstack-only-discovered-it-because-they-had-a-guy-checking-all-the-new-releases-on-steam-every-day-i-saw-the-game-the-day-it-went-up-on-steam)).

### Mobil: synlighet och press

Apple tar emot nomineringar för featuring sedan november 2024, upp till tre månader före släpp ([Apple](https://developer.apple.com/app-store/getting-featured)), och förhandsbokning kan öppnas 2–180 dagar i förväg ([Apple](https://developer.apple.com/app-store/pre-orders)). Krumit's Tale hade 859 förhandsbokningar och 3 289 förregistreringar och blev lyft av Apple. iOS står för 55–75 % av premiumintäkterna första året. **TouchArcade lades ner i september 2024** ([TouchArcade](https://toucharcade.com/2024/09/24/toucharcade-is-shutting-down/)); kvar finns Pocket Gamer, Pocket Tactics och 148Apps.

Vampire Survivors tvingades släppa mobilversionen i förtid på grund av kloner ([Game Developer](https://gamedeveloper.com/business/-i-vampire-survivors-i-dev-credits-clones-for-surprise-mobile-release)). Håll därför gapet mellan Steam och mobil kort.

### Kina och språk

**Betalspel och spel med köp i appen kräver statlig licens (ISBN) och ett kinesiskt förlag för att säljas på mobil i Kina.** Apple tillämpar kravet sedan juli 2020, processen tar minst ett halvår och bara 44 utländska spel fick licens 2025 ([NZ MFAT](https://www.mfat.govt.nz/cn/trade/mfat-market-reports/entering-chinas-mobile-gaming-market-a-guide-to-licensing-and-regulatory-approval), [PocketGamer.biz](https://www.pocketgamer.biz/complete-timeline-of-app-store-isbn-developments)). Kinesiska intäkter kommer realistiskt via Steam, där Slay the Spires early access-framgång tillskrevs Kina och streamare ([GamesBeat](https://gamesbeat.com/slay-the-spire-has-china-to-thank-for-launching-its-700000-sales-in-steam-early-access/)). Språkordning: engelska, förenklad kinesiska, japanska och koreanska, därefter tyska, franska, spanska och brasiliansk portugisiska.

### Förlag, varumärke och community

Förlag vill se en vertical slice och bevisad dragkraft. Specialister på mobilportar tar ungefär hälften: Cultist Simulator gav 422 000 euro netto första året på mobil, 211 000 efter delning ([Game Developer](https://www.gamedeveloper.com/game-platforms/data-special-cultist-simulator-s-first-year-on-mobile)). En stegvis väg är rimlig: ge ut själv på Steam och bestäm om mobilpartner när siffrorna finns. Kontrollera och registrera varumärket innan marknadsföringen börjar; ett EU-varumärke kostar 850 euro för en klass ([TMarkMetric](https://tmarkmetric.com/insights/eu-trademark-cost)).

Balansändringar är en communityfråga. Slay the Spire 2 fick över 9 000 negativa recensioner på ett dygn för en nerf som bara fanns i betagrenen ([PC Gamer](https://pcgamer.com/games/roguelike/slay-the-spire-2-players-leave-over-9-000-negative-steam-reviews-in-one-day-over-a-card-nerf-that-hasnt-even-gone-live-yet-but-chinas-steam-restrictions-might-bear-some-of-the-blame)). Långsamma men rejäla uppdateringar accepteras; Balatros stora uppdatering sköts till 2026 utan större protester.

## 13. Risker och vanliga misstag

**De största riskerna är konceptuella och kommersiella, inte tekniska: ett spel som upplevs som "Hearthstone, fast ensam", runs som är för långa och en lansering utan publik.**

| Risk | Belägg | Motåtgärd |
|---|---|---|
| Ingen egen hook | Bramble Royale; föregångarna under 1 600 recensioner | Twistkraven i avsnitt 5; test med en mening och en skärmbild |
| För långa strider och runs | Nowhere Prophet; Roguebook "3–4 gånger så långt" | Mät stridstid från första prototypen; tak på 30–45 minuter per run |
| Orättvis slump och fel svårighet vid släpp | Wildfrost ca 60 % vid släpp | Synlig information, skyddsräcken, valbar svårighet, telemetri |
| Innehållet tar slut | 10 källor om upprepning | Pool 3–6 gånger en run; prioritera fiender och händelser |
| Projektet sväller i tid | Solo-projekt på 4–5 år; LocalThunk beskriver crunch och ohälsa ([GamesRadar](https://gamesradar.com/games/roguelike/i-was-in-super-crunch-mode-balatro-creator-opens-up-on-the-toll-the-stress-of-indie-development-took-on-his-physical-and-mental-health)) | Fasgrindarna i avsnitt 14; smal lansering |
| Lansering utan publik | Median 806 wishlists i Next Fest | Butikssida och demo tidigt; festival först när publiken finns |
| Mobilporten skadar betyget | Sparförlust, liten text, värme i recensioner | Telefon först i designen; test där appen dödas mitt i strid |
| Valutor eller köpt styrka | Pirates Outlaws: "premiumspel men pay to win" | En upplåsning, inga valutor |
| Regler och animation hopkopplade | Teknisk riskanalys i underlaget | Regelkärna utan gränssnitt från dag ett |
| Butikskrav och motorversioner ändras | API 36, 16 KB-sidor, 12 testare i 14 dagar | Uppdatera motor planerat; räkna in testperioden |
| Juridik och AI-grafik | Blizzard mot Unico; avlistat spel efter "AI slop" | Eget uttryck och egna nyckelord; ingen AI i levererad grafik |

Ett särskilt misstag är att läsa genrens toppsiffror som en prognos. En förlagschef säger sig ha fått omkring 250 pitchar på roguelike-deckbuilders på tolv månader ([GamesRadar](https://www.gamesradar.com/games/roguelike/subnautica-2-exec-is-tired-of-balatro-likes-says-devs-pitched-maybe-250-roguelike-deckbuilders-in-the-last-12-months/)).

### Det här gick inte att belägga

- Inga Reddit-trådar kunde läsas; spelarbilden bygger på ersättningsforum och 38 söksammanfattningar.
- Ingen konverteringsgrad för upplåsningsköp i genren, och ingen mobilintäkt för de flesta mobilfödda deckbuilders.
- Inga offentliga budgetar för jämförbara spel.
- Inga engagemangssiffror för Hearthstones sololägen och inga intäkts- eller spelarsiffror från Riot för Path of Champions.
- Inga auktoritativa mått på strids- och run-längd, och ingen uttalad ideal längd på telefon.
- Ingen genrespecifik retention på mobil. Allmänna riktmärken är median 22 % dag 1 och 4 % dag 7, och 40 % respektive 12 % för topp tio procent ([GameDev Reports](https://gamedevreports.substack.com/p/gameanalytics-mobile-gaming-benchmarks)).
- Ingen uppmätt produktivitetsvinst av AI-verktyg i spelutveckling.
- Ingen direkt genomsökning av App Store och Google Play efter befintliga Hearthstone-lika roguelites, inklusive kinesiska titlar.
- Ingen tråd efterfrågar ordagrant "Slay the Spire med Hearthstone-strid på mobil"; efterfrågan på just den produkten är en slutsats.

## 14. Blueprint: fasplan, milstolpar och beslutspunkter

**Bygg i sju faser där varje fas ska besvara en fråga, och byt riktning eller sluta när svaret är nej.**

Längderna gäller en till tre personer och summerar till ungefär 2–3,5 år fram till mobilsläpp. Tröskelvärdena är våra förslag, förankrade i siffrorna i avsnitt 3, 8 och 11.

| # | Fas | Längd | Vad som tas fram | Go/no-go |
|---|---|---|---|---|
| 1 | Koncept och pappersprototyper | 2–6 veckor | Tre till fem varianter av twisten på papper eller i Tabletop Simulator, var och en med en mening och en skiss av en skärmbild | Go när minst en variant får fem utomstående testare att självmant vilja spela igen, en strid tar högst 4–5 turer och twisten går att förklara i en mening. Annars ny variant; byt koncept efter omkring tre månader utan träff. |
| 2 | Digital gråboxprototyp | 3–6 månader | Regelkärna utan slutlig grafik, 1 klass, 40–60 kort, 15–20 reliker, 5–6 strider, botsimulering, sparning efter varje drag | Go när 10–20 externa testare ger medianstrid under 4 minuter och run under 30, minst tre tydligt olika vinnande byggen finns och någon testare spelar tio timmar eller mer frivilligt. Annars tillbaka till fas 1. |
| 3 | Vertical slice och butikssida | 3–6 månader | En komplett run i slutlig stil på riktig telefon, orientering låst, Steam-sida med capsule och kort trailer, varumärkeskontroll | Go när nya spelare klarar första run utan förklaring, alla tryckytor håller 44 punkter, appen återupptar exakt i 100 % av testerna där den dödas, och sidan samlar wishlists utan betald trafik. |
| 4 | Offentlig demo och publikbygge | 3–6 månader | Demo med 2 klasser och 150–180 kort, kreatörsutskick, Next Fest eller temafestival, telemetri | Under ca 2 000 wishlists efter festival: gör om hooken eller håll projektet på hobbybudget. Omkring 10 000: fortsätt självfinansierat. Över 30 000: underlag för större team eller förlag. |
| 5 | Innehållsproduktion och Steam-släpp | 9–18 månader | 3–4 klasser, 250–350 kort, svårighetsstege, engelska och förenklad kinesiska, early access eller 1.0 | Släpp när kraschfria sessioner är minst 99 %, inga kort aldrig väljs eller alltid vinner i telemetrin och vinstandelen på grundnivån ligger i målintervallet. Gå vidare mot mobil vid minst 80 % positiva recensioner; under 70 % åtgärdas spelet först. |
| 6 | Mobilsläpp | 3–6 månader, delvis parallellt | iOS och Android, slutet test (12 testare, 14 dagar), soft launch i små marknader, förhandsbokning och featuring-nominering | Go när soft launch visar att nya spelare når och passerar betalväggen i en andel inom eller över planeringsintervallet 1–4 %, kraschfrekvensen är under 1 % och butiksbetyget är minst 4,5. |
| 7 | Efter lansering | 12–24 månader | Balanspatchar, gratisuppdatering, betald expansion vid månad 6–12, eventuellt konsol | Beslut vid månad 3: bär intäkterna fortsatt arbete? Expansion om köpandelen rimligen når över låga ensiffriga procent; annars underhållsläge och nästa projekt. |

**Fyra beslutspunkter utöver grindarna**

1. **Efter fas 2: behåll eller lägg ner konceptet.** Det är det billigaste tillfället att sluta. Allt före fas 3 kostar nästan bara egen tid.
2. **Efter fas 4: finansieringsväg.** Fortsätt självfinansierat, sök förlag med slice och wishlists som bevis, eller krymp omfånget. Lämna inte en anställning före den här signalen.
3. **I fas 5: early access eller direkt 1.0.** Early access passar om kärnan är klar men innehållet tunt; Slay the Spire och Peglin gick den vägen, och Slay the Spire 2 planerar ett till två år i early access ([PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-early-access-features)).
4. **Före fas 6: egen mobilutgivning eller partner.** Egen utgivning behåller hela intäkten; en portspecialist tar omkring hälften men bär arbete och butikskontakter.

## 15. Källor

**Här är de viktigaste källorna per ämne; övriga är länkade i löptexten.**

**Marknad och försäljning**
- Steams butikssidor, lästa 13 december 2026: [Slay the Spire](https://store.steampowered.com/app/646570/), [Slay the Spire 2](https://store.steampowered.com/app/2868840/), [Balatro](https://store.steampowered.com/app/2379780/), [Monster Train](https://store.steampowered.com/app/1102190/), [Wildfrost](https://store.steampowered.com/app/1811990/)
- [Steam Page Analyzer: roguelike deckbuilder-nischen](https://www.steampageanalyzer.com/niches/roguelike-deckbuilder)
- [How To Market A Game: What the hell happened in 2025](https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/) och [Leftover research from 2025](https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/)
- [Sensor Tower: Slay the Spire II](https://sensortower.com/blog/mega-crits-slay-the-spire-ii-slays-with-7-million-units-sold)
- [MobileGamer.biz: indiespel som tjänar miljoner på mobil](https://mobilegamer.biz/the-indie-games-quietly-making-millions-on-mobile/)
- [GameDiscoverCo: Meteorfall på iOS och Android](https://newsletter.gamediscover.co/p/iosandroid-sales-deep-dive-meteorfall) och [Bramble Royale](https://newsletter.gamediscover.co/p/why-did-this-excellent-roguelike)

**Närmaste föregångare**
- [Sharkbomb: tre lärdomar från Nowhere Prophet](https://sharkbombs.itch.io/nowhere-prophet/devlog/1277002/3-lessons-for-the-next-game)
- [HearthPwn: guide till Dungeon Run](https://www.hearthpwn.com/guides/4134-the-definitive-guide-to-hearthstones-dungeon-run) och [Hearthstone Top Decks om Rumble Run](https://www.hearthstonetopdecks.com/the-lazy-adventures-of-rikkar-what-went-wrong-with-rumble-run/)
- [Riot: spelaruppdatering januari 2024](https://www.riotgames.com/en/news/2024-player-update)
- [Blizzard: Duels tas bort](https://playhearthstone.com/en-us/blog/24033780/)

**Spelarmotivation och spelarröster**
- [Game Developer: Road to the IGF, Mega Crit](https://www.gamedeveloper.com/disciplines/road-to-the-igf-mega-crit-games-i-slay-the-spire-i-) och [datadriven balans](https://gamedeveloper.com/design/how-i-slay-the-spire-i-s-devs-use-data-to-balance-their-roguelike-deckbuilder)
- [ResetEra: stat-baserad meta-progression](https://www.resetera.com/threads/im-starting-to-feel-that-stat-based-meta-progression-is-starting-to-ruin-roguelites-generally-speaking.1509337/) och [varför Balatro är så beroendeframkallande](https://www.resetera.com/threads/why-is-balatro-so-addicting.1233393/)
- [HearthPwn: kommer Dungeon Run tillbaka?](https://www.hearthpwn.com/forums/hearthstone-game-modes/dungeon-run/252975-is-dungeon-run-gonna-come-back)
- [Google Play: recensioner av Slay the Spire](https://play.google.com/store/apps/details?id=com.humble.SlayTheSpire&hl=en_CA)

**Design, grafik och UX**
- [MCV: When we made Wildfrost](https://mcvuk.com/business-news/when-we-made-wildfrost/)
- [GMTK: How to find amazing game ideas](https://gmtk.substack.com/p/how-to-find-amazing-game-ideas)
- Apples riktlinjer: [Game controls](https://developer.apple.com/design/human-interface-guidelines/game-controls), [Typography](https://developer.apple.com/design/human-interface-guidelines/typography), [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- [Quantic Foundry: spelares syn på generativ AI](https://quanticfoundry.com/2025/12/18/gen-ai/)

**Teknik**
- [Godot: mobiluppdatering april 2026](https://godotengine.org/article/godot-mobile-update-apr-2026/) och [C#-stöd i 4.8](https://github.com/godotengine/godot-docs/blob/4.8/tutorials/scripting/c_sharp/index.rst)
- [Unity: prisuppdateringar](https://unity.com/products/pricing-updates)
- [METR: studie av AI-verktyg och utvecklarproduktivitet](https://arxiv.org/pdf/2507.09089)
- [Play Console Help: testkrav för nya konton](https://support.google.com/googleplay/android-developer/answer/14151465)

**Team, budget och svensk finansiering**
- [GameDev Reports: Voyer Laws genomgång av förlagsavtal](https://gamedevreports.substack.com/p/voyer-law-publishing-agreements-in)
- [Skatteverket: arbetsgivaravgifter](https://www.skatteverket.se/arbetsgivaravgifter)
- [Riksdagen: kunskapsöversikt om dataspel och brädspel](https://www.riksdagen.se/sv/dokument-och-lagar/dokument/rapport-fran-riksdagen/kunskapsoversikt-om-dataspel-och-bradspel_hd0wrfr6/html/)
- [Vinnova: Innovativa startups 2026](https://www.vinnova.se/en/calls-for-proposals/innovative-startups/innovative-startups-2026) och [Almi: innovationslån](https://www.almi.se/en/loan/innovation-loan/frequently-asked-questions-about-innovation-loan/how-much-can-i-borrow/)
- [Dataspelsbranschen: Spelutvecklarindex 2026](https://www.dataspelsbranschen.se/rapporter/dataspelsbranschen-2026-spelutvecklarindex/)

**Monetisering och lansering**
- [Android Developers Blog: Google Plays avgifter 2026](https://android-developers.googleblog.com/2026/06/play-expanded-billing.html) och [Apple Small Business Program](https://developer.apple.com/app-store/small-business-program/)
- [How To Market A Game: Next Fest februari 2026](https://howtomarketagame.com/2026/04/13/making-sense-of-the-february-2026-steam-next-fest/)
- [GameDev Reports: wishlists och konvertering](https://gamedevreports.substack.com/p/how-to-market-a-game-steam-wishlists)
- [Push to Talk: Balatros väg via mun-till-mun](https://www.pushtotalk.gg/p/the-word-of-mouth-magic-behind-balatro)
- [NZ MFAT: licenskrav för mobilspel i Kina](https://www.mfat.govt.nz/cn/trade/mfat-market-reports/entering-chinas-mobile-gaming-market-a-guide-to-licensing-and-regulatory-approval)
- [TouchArcade: nedläggningen](https://toucharcade.com/2024/09/24/toucharcade-is-shutting-down/)
