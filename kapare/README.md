# Kapare – spelbar prototyp (akt 1)

Kapare är ett roguelite-kortspel för mobil i stående läge. Striderna spelas
på fyra filer mot en fiende som visar sina nästa kort i en öppen kö. Twisten
heter **Kapa**: en gång per tur kan du ta fiendens främsta kort innan det
spelas och använda det själv. Hela designen står i rapporten under
`reports/`, avsnitt 6.

Det här är en gråbox-prototyp. Allt är rutor och text, utan riktig grafik och
ljud. Den är byggd för att testa om reglerna är roliga innan något ritas.

## Det här finns med

- Striden med alla regler från designen: mana, kön, Kapa, öppna filer, flytt,
  Bred, Snabb, Sköld, Tung, Låst och Ångra.
- Fyra fiendemöten: Dimpatrullen, Dimskarven, eliten Dimkaptenen och bossen
  Fyrvaktaren, med fas 2 och Fyrljus.
- Klassen Kaparen med en startlek på 12 kort, 12 olika spelarkort och 5
  reliker. Av fiendens 8 kort går alla utom bossens låsta att kapa.
- En hel akt: karta, strider, händelse, hamn, belöningar och slutskärm.
- Runnen sparas automatiskt och kan fortsättas från titelskärmen.

## Installera Godot på datorn

1. Gå till godotengine.org och ladda ner **Godot 4.8**, standardversionen.
   .NET-versionen behövs inte.
2. **Windows:** packa upp zip-filen och starta `Godot_v4.8-stable_win64.exe`.
   Godot behöver ingen installation.
   **Mac:** öppna zip-filen och dra Godot till Program.
3. Packa upp projektet i din Godot-mapp på skrivbordet, så att filen
   `project.godot` hamnar till exempel i `Skrivbord/Godot/kapare/project.godot`.
   Projektet kan du ladda ner som zip, eller hämta från GitHub-grenen
   `claude/tender-johnson-fnughr` (mappen `kapare/`).

## Öppna och spela

1. Starta Godot. Projekthanteraren öppnas.
2. Välj **Importera** och sedan filen `project.godot` i mappen `kapare`.
   Godot öppnar projektet i redigeraren.
3. Tryck på **spela-knappen** uppe till höger, eller **F5**. Spelet öppnas i
   ett smalt fönster i mobilformat.

Så styr du med musen, eller med fingret på en telefon:

- **Spela ett kort:** tryck på kortet i handen och sedan på en tom plats på
  din rad. En order spelas på sitt mål. Kort utan mål spelas med ett andra
  tryck på kortet.
- **Anfall:** tryck på en egen enhet med grön kant och sedan på en
  fiendeenhet, eller på ledaren om filen är öppen. Möjliga mål lyser gult.
- **Flytta:** tryck på en egen enhet och sedan på en tom grannplats. Det
  går en gång per tur.
- **Kapa:** tryck på Kapa-rutan bredvid fiendens kö.
- Siffrorna mellan raderna visar vart varje fiende slår nästa tur.
  **Logg** visar allt som hänt i striden.
- Tryck på ett kort i kön, en fiende eller ledaren för att läsa vad den gör.

Under **Så spelar du** på titelskärmen finns hela regeln i korthet.

## Köra testerna

Regelkärnan har huvudlösa tester. I en terminal, i mappen `kapare`:

```
godot --headless --path . -s res://tests/run_tests.gd
godot --headless --path . -s res://tests/ui_run.gd
```

På Windows ersätter du `godot` med hela sökvägen till exe-filen. Det första
skriptet kontrollerar reglerna, bland annat exempelturen i rapporten. Det
andra spelar en hel run genom samma tryck som skärmen använder. Ge
`ui_run.gd` en mapp efter `--` och kör utan `--headless`, så sparar den
också skärmbilder.

## Så är koden ordnad

| Mapp | Innehåll |
|---|---|
| `core/cards.gd` | Alla kort som data. Ett nytt kort är en rad, om effekten redan finns. |
| `core/encounters.gd` | Fiendemöten: ledare, kö i band och förmågor. |
| `core/combat.gd` | Regelkärnan för en strid. Ren data, ingen grafik, så den kan testas och ångras. |
| `core/run.gd` | En run: liv, lek, dukater, reliker, karta, hamn och sparning. |
| `ui/fight_view.gd` | Stridsskärmen. Ritas om från regelkärnan efter varje drag. |
| `ui/main.gd` | Övriga skärmar och sparningen. |
| `ui/kit.gd` | Färger, paneler, knappar och kortrutor. |
| `tests/` | Regeltester och en UI-genomspelning. |

Spelets data och regler ligger helt i `core/`. Riktig grafik kan därför
ersätta `ui/` senare utan att reglerna ändras.

## Till telefonen senare

- **Android:** installera exportmallarna (Redigerare → Hantera exportmallar),
  lägg till en Android-export och följ Godots guide för Android-export.
- **iPhone:** kräver en Mac med Xcode och ett Apple-utvecklarkonto.

Prototypen är byggd för 393 × 852 punkter i stående läge och följer
telefonens säkra område runt notch och hemlist.
