# Release

Release = tag `vX.Y.Z` → `.github/workflows/release-ios.yml` (TestFlight) a
`release-android.yml` (Firebase App Tester + AAB). Workflowy pocházejí ze šablon
v repu Distribution (`scripts/align-project.sh`). Opravy patří tam, ne sem.

- Bundle id / applicationId: `com.ol1n.princesschess`
- Složka appky v Distribution: `Chess4Princesses` (`Apple/Chess4Princesses/`, `Android/Chess4Princesses/`)

## Jednorázové ruční kroky

### iOS
1. developer.apple.com → Identifiers: App ID `com.ol1n.princesschess` (pokud ještě není).
2. Profiles → Distribution → **App Store** → App ID `com.ol1n.princesschess`
   → stáhnout `.mobileprovision` do `Distribution/Apple/Chess4Princesses/`.
3. App Store Connect: appka s tímto bundle id (už existuje, buildy jsou v TestFlightu).

### Android
1. Upload keystore: `keytool -genkeypair -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`
   → `Distribution/Android/Chess4Princesses/upload-keystore.jks`, heslo a alias do Bitwardenu
   (postup a název položky viz `Distribution/README.md`).
2. Firebase konzole: přidat Android appku `com.ol1n.princesschess` (kvůli App Testeru).
3. Google Play Console: vytvořit appku, až půjde do storu.

### GitHub secrets
```sh
bw list items --pretty > ~/.bw_cache.json
<Distribution>/scripts/setup-gh-secrets.sh --repo lioilsources/Chess4Princesses
```
Script nastaví iOS certifikát, ASC API klíč, profil, Android keystore a Firebase.

Anonymní statistiky (`docs/telemetry.md`) potřebují secrets `TELEMETRY_KEY` a `TELEMETRY_HOST`
(nastavuje Distribution, hodnoty nikdy do repa). Bez nich je build tichý: nic neměří ani
neposílá a vypínač v Nastavení se neukáže.

## Formuláře obchodů (od vydání se statistikami)
Podle `stores/formulare.md`, profil `game` s telemetrií. Štítek se mění ve **stejném
vydání**, které statistiky poprvé posílá; vydání bez nich mají „Data Not Collected“.

- App Store Connect → App Privacy: **Usage Data** (Product Interaction) a **Diagnostics**
  (Other Diagnostic Data), účel Analytics, **nepropojené s identitou**, **nesledování**
  (Tracking: No), šifrováno při přenosu, smazat nejde (anonymní).
- Kids kategorie: **ne** (od 27. 12. 2026 appka není dětská, kategorie Education, věk 4+).
- Google Play: `docs/play_console.md` §3 (cílová skupina 13+) a §4 (Data safety).

## Vydání
```sh
git fetch --tags
git tag v1.0.1 && git push origin v1.0.1
gh run list -R lioilsources/Chess4Princesses --limit 5
```
Číslo buildu bere workflow z čísla běhu, verze pochází z tagu.
