# Google Play Console — podklady k prvnímu vydání

Odpovědi do formulářů v Play Console pro `com.ol1n.princesschess`. Grafika a texty
jsou v `fastlane/metadata/android/` (formát `fastlane supply`), build je AAB z GitHub
Release tagu (`release-android.yml`). Postup podpisu a tagů je v `docs/release.md`.

## 1. Vytvoření appky
- Název: `Chess Kingdom` (cs: `Šachové království`), výchozí jazyk **en-US**
- Typ: **Game**, zdarma (z „zdarma“ už nejde přepnout na placenou)
- Prohlášení: Developer Program Policies, US export laws → ano

## 2. App content (Policy → App content)
| Formulář | Odpověď |
|---|---|
| Privacy policy | `https://lioilsources.github.io/Chess4Princesses/privacy.html` |
| App access | All functionality is available without special access (žádný účet) |
| Ads | No, my app does not contain ads |
| Content rating (IARC) | Kategorie *Game*. Násilí: jen kreslené figurky, které se „strčí“, bez krve a bez realistické podoby → *cartoon/fantasy, mild*. Strach, sex, vulgarity, drogy, hazard: ne. Interakce uživatelů, sdílení polohy, nákupy: ne. Neomezený přístup na internet: **ne** (appka čte jen vlastní feed partií, žádný prohlížeč) |
| Target audience | viz §3 |
| News app | No |
| COVID-19 apps | No (není to aplikace kolem COVID) |
| Data safety | viz §4 |
| Government apps | No |
| Financial features | My app doesn't provide any financial features |
| Health | No health features |
| Advertising ID | No (manifest nemá `AD_ID`, žádné SDK ho nepoužívá) |

## 3. Target audience — 13+, mimo Families
Od 27. 12. 2026 není appka dětská (Olin: „nechci dětské appky“, pravidlo platí pro všechny
appky od 23. 12.). Cílová skupina v Play je **13–15, 16–17 a 18+**, nikdy žádná skupina pod
13 let, takže appka nespadá pod Families policy ani program „Designed for Families“.
Appku používá rodič s dítětem; listing a texty to tak mají říkat (pro rodiče a jejich děti).

Na otázku „unintentionally appeal to children“ odpovědět podle listingu pravdivě; když ji Play
přesto vrátí s tím, že listing láká děti, upravit listing (texty, obrázky), ne cílovou skupinu.

Do 27. 12. 2026 byla zaškrtnutá skupina 5 and under a 6–8 (Families policy). Změnu v Play
Console dělá koordinační session, ne tohle repo.

## 4. Data safety
Platí od prvního vydání s anonymními statistikami (`ol1n_telemetry`, `docs/telemetry.md`).
Štítek se mění **ve stejném vydání**, které statistiky poprvé posílá (buildy s secrets
`TELEMETRY_KEY` a `TELEMETRY_HOST`); starší vydání měla „No data collected“.

- Does your app collect or share any of the required user data types? **Yes**
- Collected types: **App activity → App interactions** (Usage Data) a
  **App info and performance → Diagnostics**. Nic jiného (žádná poloha, kontakty,
  identifikátory, fotky, osobní údaje).
- Shared with third parties: **No**
- Processed ephemerally: No (uchovávají se 12 měsíců, viz `docs/privacy.html`)
- Required or optional: **Optional** (vypínač „Anonymní statistiky“ v Nastavení)
- Purpose: **Analytics**
- Linked to identity: ne (bez účtu, bez ID zařízení, relace má náhodné ID jen v paměti)
- Used for tracking: ne
- Data encrypted in transit: **Yes** (statistiky i feed jen přes HTTPS)
- Users can request deletion: **No**, data jsou anonymní a nejde je dohledat
- Account deletion: n/a (bez účtů)

Odůvodnění: postup a nastavení zůstávají v `shared_preferences` na zařízení. Ven jdou jen
anonymní statistiky na vlastní server provozovatele (StoreMetrics) a volitelný feed
`feed.ol1n.com`, který nedostává žádný identifikátor, cookie ani údaje o dítěti (viz
`docs/privacy.html`, `docs/feed.md`, `docs/telemetry.md`).

## 5. Store listing (Grow → Store presence → Main store listing)
- Texty: `fastlane/metadata/android/<locale>/{title,short_description,full_description}.txt`
  (46 jazyků, délky ověřené: 30 / 80 / 4000)
- Ikona 512×512 a feature graphic 1024×500: `fastlane/metadata/android/{en-US,cs-CZ}/images/`
  (ostatní jazyky přebírají en-US)
- Screenshoty: `images/phoneScreenshots/` (1320×2640) a `images/tenInchScreenshots/`
  (2064×2752), oboje cs-CZ a en-US. **Play bere nejvýš 8 na typ zařízení**, ale scén je 10:
  při nahrávání vynechat dvě (např. `08` mistr a vyzyvatel, `07` zlatá tabule).
- Kategorie: **Educational** (Game), tagy: Chess, Board, Educational, Kids
- Kontakt: e-mail z privacy policy, web `https://lioilsources.github.io/Chess4Princesses/`

Nahrát ručně, nebo najednou všechny jazyky přes fastlane (potřebuje service account
s přístupem k appce, JSON klíč nikdy do repa):
```sh
fastlane supply --package_name com.ol1n.princesschess --json_key <klíč.json> \
  --metadata_path fastlane/metadata/android --skip_upload_apk --skip_upload_aab
```

## 6. Vydání
1. **Play App Signing**: při prvním AAB nechat Google spravovat app signing key. Náš
   keystore z `Distribution/Android/Chess4Princesses/` je *upload key*.
2. První AAB nahrát ručně (stáhnout z GitHub Release posledního tagu `vX.Y.Z`).
   Play vyžaduje rostoucí `versionCode`, workflow bere číslo běhu, takže každý nový tag stačí.
3. **Osobní vývojářský účet založený po 13. 11. 2023:** produkce se odemkne až po
   uzavřeném testu (Closed testing) s **alespoň 12 testery, kteří jsou přihlášení 14 dní
   v kuse**. Účet organizace tuhle podmínku nemá.
   - Closed testing → Create track → nahrát AAB → seznam testerů (Google účty / Google Group)
     → poslat jim opt-in odkaz.
   - Po 14 dnech: Dashboard → *Apply for production* (dotazník o průběhu testu).
4. Produkce: Production → Create release → AAB → Countries (všechny) → Review.
