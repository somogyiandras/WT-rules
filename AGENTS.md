# WT-rules – projektutasítások

## A projekt célja

A World Taekwondo (WT) Kyorugi versenyszabályok és értelmezésük magyar
fordításának karbantartása és kiadásra alkalmas PDF-dokumentum előállítása.
A projekt GitHub-tárolója: `somogyiandras/WT-rules`.

A fordítás és a LaTeX-megvalósítás külön feladat. A tulajdonos szeretné
megérteni a megoldásokat, de a megvalósítás és ellenőrzés elvégzését is
kéri, ha fejlesztési feladatot ad.

## A tartalom védelme

- A magyar szabályszöveg, a szabálypontok sorrendje és számozása, valamint
  a táblázatok adatai a fordítás tartalmi részét képezik.
- Tipográfiai, szerkezeti vagy programozási feladat során ne változtasd meg
  hallgatólagosan a fordítás tartalmát, terminológiáját, számozását, értékeit,
  határértékeit vagy a szabályok értelmét.
- Ha elírást, ellentmondást, hiányzó fordítást vagy hibásnak látszó szabályadatot
  találsz, jelezd külön. Javítás csak külön kérés vagy jóváhagyás alapján.
  A korábbi fordítások és a megfelelő eredeti WT-kiadás az irányadók.
- Fordítási feladat során használj egyértelmű, tömör, objektív, következetes
  magyar szaknyelvet. A már elfogadott terminológiát őrizd meg; például
  a contestant bevett fordítása „versenyző”. A koreai vezényszavak
  átírását és a magyar idézőjeleket őrizd meg.
- Különböztesd meg az eredeti szabályszöveget, az Értelmezést, a Magyarázatot
  és a hazai alkalmazáshoz készült kiegészítéseket.

## Forráskód és könyvtárszerkezet

Mindig a ténylegesen kijelölt ág és a munkakönyvtár aktuális állapotából
indulj ki. Ne feltételezd, hogy a fő ág már tartalmazza a folyamatban lévő
helyi változtatásokat.

- `main.tex`: dokumentumosztály, dokumentumadatok, a cikkelyek és szabálypontok
  logikai szerkezete, a szükséges egységek betöltése.
- `text/`: a fordítás szövegállományai; a fájlnevek a szabálypontokhoz
  tartoznak. Az `_e` magyarázatot, az `_i` értelmezést jelöl.
  A meglévő fájlneveket és hivatkozásokat őrizd meg.
- `layout/`: formázási és újrafelhasználható LaTeX-parancsok, például
  `enumeration.tex` és `tables.tex` (ha már léteznek).
- `figures/`: ábrák; SVG-forrásokból Inkscape-pel előállított PDF-ek.
- `fonts/`: a projekthez kiválasztott fontfájlok, relatív elérési úttal.
- `Makefile`: dokumentumgenerálás és az ábrák előállítása.

A könyvtárstruktúra fokozatosan alakul. Ne vezess be szükségtelen
könyvtárakat, és ne építsd át egyszerre a teljes dokumentumot.

## LaTeX- és tipográfiai elvek

- Fordítómotor: LuaLaTeX. UTF-8 forráskód, magyar speciális karakterekkel.
- A betűtípus kiválasztására a fontspec csomag szolgál. Az Inter a
  kiválasztott törzsszöveg-betűcsalád; a projektben meglévő fontfájlokat
  és a tényleges beállításokat ellenőrizd. Ne cseréld le a fontot,
  ne használj abszolút helyi fontútvonalat, és ne tölts le új fontot
  külön egyeztetés nélkül.
- A magyar tipográfia legyen következetes: magyar idézőjelek (U+201E,
  U+201D), megfelelő kötő- és nagykötőjelek, nem törhető szóköz a szám
  és a mértékegység között, ahol indokolt.
- Ne használj matematikai módot pusztán a kötőjel, nagykötőjel vagy
  szöveges előjel megjelenítésére.
- A többszintű számozott felsorolások őrizzék meg a szabálykönyv
  hierarchiáját. A formázást központilag, lehetőleg enumitem segítségével
  kezeld. A szabálypontok azonosítói ne változzanak.
- A teljes szélességű táblázatok a felsorolás mélységétől függetlenül a
  szövegtükör két széléhez igazodjanak; szélességük `\textwidth`.
  Ne lógjanak ki a cikkely címsávjából.
- A táblázatok cellái szükség esetén tördelhetők legyenek. A méretezési
  hibákat ne fedjük el globális betűkicsinyítéssel vagy a figyelmeztetések
  elnémításával.
- Az értelmezések, magyarázatok és hazai kiegészítések tipográfiailag
  különüljenek el a normatív szövegtől.
- A létező megjelenést alapértelmezésben tartsd meg; új vizuális
  megoldás csak az adott feladat keretein belül.

## Programozási és refaktorálási elvek

- Válaszd szét a tartalmat, a dokumentum logikai szerkezetét, az
  adatfeldolgozást és a tipográfiát.
- A visszatérő logikai elemekhez használj szemantikus, újrafelhasználható
  parancsokat (például `\ruletext`, `\weightclass`).
- Törekedj egyszerű, olvasható implementációra. Az adatfeldolgozáshoz
  használható az expl3, ha tisztább és megbízhatóbb a hagyományos makróknál.
  A megoldás ne legyen szükségtelenül általános vagy túlzottan bonyolult.
- A saját belső makrókhoz és változókhoz használj ütközésmentes,
  projektspecifikus neveket. Ne definiáld felül a TeX vagy LuaTeX
  primitív parancsait.
- A táblázatgenerálás során az adatokat lehetőleg a tabularx futása előtt
  dolgozd fel: a tabularx a méretezés során többször is feldolgozhatja a
  táblázat tartalmát.
- A súlycsoportok táblázatainál egyetlen hiteles határértéklistából
  származtatható a kategóriajelölés és a szöveges leírás; a határértékek
  bevonása vagy kizárása (legfeljebb, felett) maradjon pontos.
  A legfelső kategória jelölése pozitív előjelű, a többi felső határát
  nagykötőjeles jelölés mutatja. Ellenőrizd a generált sorok adatait
  a meglévő táblázattal; eltérés esetén jelentsd, ne javítsd találomra.
- Új függőséget csak indokolt esetben vezess be, és magyarázd meg az okát.
- Az új kód legyen jól áttekinthető, a fontos, kevésbé nyilvánvaló
  LaTeX-sajátosságokat rövid megjegyzések magyarázzák.

## Fordítás és ellenőrzés

A repó gyökérkönyvtárából indulj. Ellenőrizd az aktuális Makefile-t és
az elérhető függőségeket. A jelenlegi dokumentumgenerálási parancs:

```bash
make
```

Ha kizárólag LaTeX-, layout- vagy fontbeállítás változott, és a Makefile
függőségei ezt nem követik, illetve a meglévő ábrák rendelkezésre állnak,
a PDF közvetlen újrafordítása:

```bash
latexmk -lualatex -jobname=szabalyok main.tex
```

- A módosítás előtt és után lehetőség szerint fordítsd le a dokumentumot.
  Ha egy meglévő hiba akadályozza a fordítást, jelezd azt.
- A logban ellenőrizd a LaTeX-hibákat, a hiányzó karaktereket,
  fonthelyettesítéseket, hibás hivatkozásokat és Overfull hbox jelzéseket.
  Az új figyelmeztetéseket különítsd el a kiindulási állapot meglévő
  figyelmeztetéseitől.
- Táblázatok módosításakor ellenőrizd a tartalmat, a sor- és oszlopszámot,
  a szélességet, a szélek igazítását és a sortöréseket. Ha lehetséges,
  vizuálisan is ellenőrizd a PDF érintett oldalait.
- Fontváltoztatásnál a log és szükség esetén a `pdffonts szabalyok.pdf`
  segítségével ellenőrizd, valóban a kívánt font szerepel-e a PDF-ben.
  A beillesztett PDF-ábrák saját fontjai és a matematikai fontok ettől
  még eltérhetnek.
- Ne állítsd, hogy egy teszt sikerült, ha nem futott le. Ha a
  környezetből hiányzik a fordító, egy csomag, font vagy ábra, mondd meg
  pontosan, mi akadályozta az ellenőrzést. Ne cseréld le észrevétlenül
  a hiányzó függőségeket vagy a fontot.
- Generált ideiglenes fájlokat ne adj hozzá a verziókezeléshez; a PDF és
  ábrák esetében kövesd a repó meglévő verziókezelési konvencióját.

## Git és együttműködés

- Ellenőrizd az ágat és a munkafa állapotát (git status) a módosítások előtt.
  A tulajdonos folyamatban lévő változtatásait ne írd felül.
- Dolgozz a kijelölt fejlesztési ágon vagy a Codex által létrehozott
  feladathoz tartozó munkaágon. Ne módosíts másik ágat, ne egyesíts
  változtatásokat a fő ágba, és ne használj force push-t.
- Kis, összefüggő változtatásokat készíts. A tartalmi változtatást,
  a refaktorálást és a vizuális módosítást lehetőleg külön kezeld.
- Ne végezz a feladathoz nem kapcsolódó átnevezést, tömeges formázást,
  függőségfrissítést vagy teljes dokumentumátalakítást.
- A feladat végén foglald össze magyarul: mit változtattál és miért,
  mely fájlokat érintette, hogyan használandók az új makrók, milyen
  ellenőrzéseket végeztél, mi nem ellenőrizhető, és milyen döntések
  igénylik még a tulajdonos jóváhagyását.
