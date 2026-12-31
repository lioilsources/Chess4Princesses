# ROADMAP — Chess4Princesses

Flutter appka (iOS+Android), která učí pětileté dítě šachy příběhy, minihrami a bitvami armád (Flame), s Cloudflare Worker relay pro živé partie.

Rozdíl mezi plánem a skutečným stavem k **31. 12. 2026**, ověřeno proti hlavní větvi repa. Co z repa ověřit nejde, je označené „neověřeno“.

## Stav

- Stav: aktivní
- Poslední commit 2026-12-27
- Sdílené balíčky: telemetrie, žádost o hodnocení; chybí Ol1n Pass

## Zbývá

- [ ] Živé přehrávání, plán 06: relay a hlavní část běží; L5 vydání: hlasové klipy cs/en pro události replay, test s dcerou do `docs/kid_tests.md`, deploy Workeru + `FEED_BASE_URL` do release buildů (částečně ověřeno) (`zdroj: Prompts/06-ZIVY_PRENOS_PLAN.md §12, docs/DECISIONS.md`)
- [ ] Slavné partie, plán 05: G4 dětská vrstva (příběhy, hlas, hádej tah), G5 objem (šampioni, turnaje); `data/games` má zatím jen 3 soubory (`zdroj: Prompts/05-SLAVNE_PARTIE_PLAN.md`)
- [ ] Cíle lekcí pro moduly 4–12, hra proti botovi / pass-and-play obrazovka (boti 1–4 existují, UI v `lib/features` ne), turnaje a diplom (`zdroj: docs/DECISIONS.md „Not done yet“`)
- [ ] Bitevní pózy (attack/hit/victory) pro armády Archion, odlišitelnost figur (včelky, ovoce, dinosauři), test dítěte na velikost šachovnice (`zdroj: docs/DECISIONS.md, Prompts/04-HANDOFF-archion-armies.md`)
- [ ] Monetizace (dvě armády zdarma, zbytek balíčky): všech 14 armád je otevřeno; `ol1n_pass` v pubspec chybí (`zdroj: docs/DECISIONS.md, pubspec.yaml`)
- [ ] SFX/hudba; parent toggle pro hlas; poslech a ladění výslovnosti narátora (neověřeno) (`zdroj: docs/DECISIONS.md`)
- [ ] Obchody: podání Play/App Store, screenshoty a store listing (stav neověřen) (`zdroj: docs/release.md`)

## Údržba

Po milníku odškrtni hotové, doplň nové a oprav datum. Podrobnosti patří do plánů, tady je jen výtah.
