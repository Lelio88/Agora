# Agora — Contexte d'Opération et Garde-Fous Agentiques

Résolvez les problèmes sans introduire de régression ni de dette technique architecturale.

## I. Finalité

**Application** : Agora — agendas partagés en groupe (Android + web), avec un bot Discord.
**Objectif métier** : chacun garde son agenda (saisi dans l'app ou importé par lien iCal) et le partage dans des groupes au niveau de détail qu'il choisit ; le groupe voit qui est pris, trouve des créneaux communs, et un bot Discord réglé depuis l'app publie l'agenda. Public visé : tout public, via le Play Store. Robots d'entraînement IA **refusés** (`app/web/robots.txt` + en-tête `tdm-reservation`) ; moteurs de recherche admis.

## II. Architecture

**Modèle** : monorepo à trois briques. Une app Flutter feature-first (Clean Architecture), un backend Supabase où la **règle de vie privée vit en SQL** (RLS + une fonction de résolution unique), et un worker Go (iCal, récurrences, Discord) branché en direct sur Postgres.

**Détails complets** (modèle de données, règle de visibilité, flux d'une requête, droits, iCal, Discord, tests, anti-patterns) : voir [`docs/architecture.md`](./docs/architecture.md), et ses annexes [`auth`](./docs/auth-architecture.md), [`calendar`](./docs/calendar-architecture.md), [`groups`](./docs/groups-architecture.md), [`ics`](./docs/ics-architecture.md), [`discord`](./docs/discord-architecture.md), [`mcp`](./docs/mcp-architecture.md) (assistants IA) et [`deployment`](./docs/deployment.md). Périmètre et étapes : [`docs/roadmap.md`](./docs/roadmap.md).

Topologie rapide :
- `app/lib/src/features/<f>/{domain,data,application,presentation}/` — les features.
- `app/lib/src/` — `composition_root.dart`, `app.dart`, `routing/`, `supabase/`, `exceptions/`, `logging/`, `localization/` (ARB).
- `supabase/migrations/` — schéma, RLS, RPC ; `supabase/tests/` — pgTAP ; `config.toml` — pile locale sur les ports 553xx.
- `deploy/` — mise en ligne : compose de prod, rôles, `migrate.sh`, vhost Caddy, bootstrap, répétition locale (`rehearsal/`) ; `.github/workflows/deploy.yml` sur la branche `release`.
- `worker/cmd/worker/` — le binaire ; `worker/internal/{config,database,httpx}/` (`database.Listen` : écoute LISTEN partagée) ; `worker/recurrence/` — dépliage des séries (`Expand` pur, `Service`, `PgStore`) ; `worker/ics/` — relecture des flux iCal (garde SSRF, `Fetch`, `Parse`, `Service`, `PgStore`) ; `worker/discord/` — bot (interactions signées, commandes, créneaux, récaps et rappels, `PgStore`) ; `worker/authgate/` — passerelle devant GoTrue (mêmes réponses, même délai, compte ou pas) et garde des routes de compte (jetons d'assistant refusés) ; `worker/assistant/` — serveur MCP des assistants IA (jeton jugé par GoTrue, outils au nom du membre) ; `worker/slots/` — créneaux communs (`/dispo`, MCP) ; `worker/vendor/` — dépendances vendorisées.

## III. Pile Technologique

*Versions contraintes par `app/pubspec.yaml` et `worker/go.mod`. N'introduisez aucune dépendance alternative sans approbation.*

- **App** : Dart ^3.13 / Flutter stable ; `flutter_riverpod` ^3.4 **sans codegen**, `go_router` ^18, `supabase_flutter` ^2.17, `flutter_timezone` ^5.1, `kalender` ^0.31 (vues d'agenda ; 0.x : API mouvante, garder la version mineure), `url_launcher` ^6.3 (pages légales ouvertes hors de l'app ; `<queries>` déclaré dans le manifeste Android), `webview_flutter` ^4.14 (Android seul : le widget Turnstile, servi par `app/web/captcha.html`), `audioplayers` ^6.8 (le seul jingle de l'app, celui de l'intro), `share_plus` ^13.3 (feuille de partage d'Android pour une invitation ; jamais sur le web, où elle retombe sur un lien e-mail), `home_widget` ^0.11 (Android : le widget d'écran d'accueil), `http` ^1.6 (le service d'adresses de l'IGN, seul hôte appelé hors Supabase et Turnstile ; déjà tiré par `supabase_flutter`), `flutter_localizations` + `intl`.
- **Backend** : Supabase (Postgres 17, GoTrue, PostgREST), auto-hébergé sur Hetzner en prod ; CLI ≥ 2.114 en local.
- **Worker** : Go 1.26 ; `pgx/v5` (Postgres en direct, rôle `agora_worker`), `teambition/rrule-go` (RRULE), `emersion/go-ical` (lecture iCal), `modelcontextprotocol/go-sdk` (serveur MCP), `time/tzdata` embarqué. **Dépendances vendorisées** : après tout `go get`, `go mod tidy && go mod vendor`, et committer `worker/vendor/`.
- **Auth** : e-mail + mot de passe (SMTP Brevo), et « Continuer avec Google / Discord » (OAuth, `GOTRUE_EXTERNAL_*`). Les boutons suivent `AGORA_SIGN_IN_PROVIDERS` du build : ne jamais y mettre un fournisseur que le `.env` du serveur n'active pas.
- **Android** : `applicationId` **`app.agora`**, figé dès le premier envoi au Play Store. Signature d'envoi : `../.agora-secrets/upload-keystore.jks`, câblée par `app/android/key.properties` (gitignoré) — conventions dans `../docs/android-signing-guide.md`.

## IV. Garde-Fous non négociables

1. **Vie privée : deux chemins de sortie, et deux seulement.** Le détail d'un rdv d'autrui ne se lit que via `private.resolve_group_agenda` (par `group_agenda()` ou le worker), ou copié une fois par un lien de profil (`private.copy_profile_events`, même règle de niveau). Niveau effectif : le plus restrictif de `share_level`, `calendars.visibility` et `events.visibility`. Discord plafonne les rdv perso à `busy` ; un rdv accepté dans un autre groupe n'est jamais plus que `busy`. Toute évolution de la règle ajoute son test pgTAP.
2. **Droits Supabase fermés par défaut** : RLS **et** GRANT par colonne à `authenticated` (rien à `anon`) ; toute table nouvelle commence par `revoke all ... from anon, authenticated` (la base accorde tout par défaut, `public_grants_test.sql` le vérifie). Toute fonction nouvelle : `revoke execute ... from public, anon`, puis accord explicite. `SECURITY DEFINER` toujours avec `search_path = ''`. Les helpers RLS vivent dans le schéma `private`. Un jeton d'assistant IA (claim `client_id`) ne vaut que pour `/mcp` : PostgREST, le temps réel et GoTrue (toute route qui reçoit un jeton) le refusent ; le worker n'agit au nom d'un membre que par `SET LOCAL ROLE authenticated` + claims `{sub}` dans la même transaction.
3. **Migrations immuables** : une migration déjà appliquée en prod n'est **jamais** modifiée. Corriger = nouvelle migration.
4. **Secrets hors du dépôt, qui est public** : URL et clé de build dans `app/config/<env>.json` (gitignoré), secrets serveur dans `../.agora-secrets/`. Une URL iCal est un secret : ni affichée, ni journalisée, ni renvoyée par l'API.
5. **Le worker est l'unique implémentation des RRULE** : l'app lit l'agenda par `my_agenda()`, jamais la ligne maîtresse d'une série. Il n'écrit les rdv importés que par `private.ics_apply`, jamais `events.visibility`, note un échec par un code connu (jamais le texte d'une erreur, qui contiendrait l'URL) et contrôle le SSRF sur l'adresse **résolue** à chaque connexion. `AGORA_ICS_ALLOW_PRIVATE_NETWORK` ne se pose qu'en local.
6. **Couplage Flutter** : `presentation` n'importe jamais `data`, et seule la composition root branche les implémentations. Les erreurs sont des `AppException` scellées ; seul `AppLogger` journalise.
7. **Deux langues** : toute chaîne d'interface naît dans `app_fr.arb` (avec sa description) et reçoit sa traduction dans `app_en.arb`, dans le même commit. **L'app tutoie** (écrans, e-mails, bot Discord, assistant) ; la fiche Play, le site et les pages légales vouvoient.

## V. Flux de Travail (Explore → Plan → Code → Verify)

1. **Exploration** — lire les fichiers adjacents pour calquer les patterns.
2. **Planification** — soumettre l'approche pour tout changement non trivial, a fortiori s'il touche la vie privée.
3. **TDD** — écrire le test en premier, vérifier qu'il échoue, **ne plus l'altérer**.
4. **Implémentation** — code minimal pour faire passer le test.
5. **Vérification** — `flutter analyze` (zéro issue) + `flutter test` ; `supabase test db` ; `go vet ./... && go test -race ./...`.

**Auto-documentation des packages** — tout nouveau fichier Dart (`library;`), package Go ou migration publie en tête un commentaire-doc : (1) ce qu'il fait, (2) les choix non évidents et leur motivation, (3) les invariants à préserver, (4) un exemple d'usage si l'API n'est pas évidente.

## VI. Commandes de Développement

```bash
supabase start                   # pile locale (API :55321, DB :55322) — Docker Desktop lancé
supabase db reset                # rejoue les migrations sur une base vierge
supabase test db                 # tests pgTAP (visibilité, groupes, droits)
bash supabase/checks/account_deletion_race.sh  # concurrence de la suppression de compte
supabase migration new <slug>    # nouvelle migration
cd app && flutter analyze && flutter test
cd app && flutter run -d chrome --web-port 58090 --dart-define-from-file=config/local.json  # copier local.json.example (liens d'invitation sur ce port)
node --test tools/web/store_redirect.test.mjs   # redirection Play Store des liens de partage (Android)
cd worker && go vet ./... && go test -race ./...
AGORA_TEST_DATABASE_URL=postgresql://agora_worker:agora-worker-local@127.0.0.1:55322/postgres \
AGORA_TEST_ADMIN_URL=postgresql://postgres:postgres@127.0.0.1:55322/postgres \
  go test -race -tags integration ./...   # PgStore (récurrences, iCal, Discord, assistant) et LISTEN contre la pile locale
AGORA_DATABASE_URL=postgresql://agora_worker:agora-worker-local@127.0.0.1:55322/postgres \
  go run ./cmd/worker              # séries, flux iCal ; AGORA_HTTP_ADDR (défaut :8080), /healthz ; AGORA_ICS_ALLOW_PRIVATE_NETWORK=true lève la garde SSRF (local seulement)
cd worker && go mod tidy && go mod vendor   # après tout changement de dépendance Go
sh deploy/rehearsal/rehearse.sh   # répète la mise en ligne en local (--keep : garder la pile)
# E-mails locaux (codes de confirmation, réinitialisation) : Mailpit sur http://127.0.0.1:55324
```

## VII. Maintenance documentaire

**Règle d'or** : le diff du code et le diff de la doc correspondante sont dans **le même commit**.

| Modification | Fichier à mettre à jour |
|---|---|
| Table, colonne, RLS ou RPC | nouvelle migration (+ GRANT) + test pgTAP + `docs/architecture.md` §2-4 |
| Séries, exceptions, dépliage, agendas, écran d'agenda, rdv semblables, lien de profil | `docs/calendar-architecture.md` + tests pgTAP (`agenda`, `calendars`, `series_move`, `contact_calendars`, `similar_events`, `profile_link`) + tests Go de `worker/recurrence/` ; lien de profil : aussi `confidentialite.html` + `liens-inter-apps.md` du dépôt méta |
| Groupes, invitations, rôles, agenda de groupe, rdv de groupe et réponses, créneaux communs, jumelage | `docs/groups-architecture.md` + tests pgTAP (`groups`, `group_management`, `group_lifecycle`, `group_events`, `group_twins`, `visibility`) + `free_slots_test.dart`, `twin_test.dart` ; un lien entre apps qui change (jumelage, rdv `#/event` : `docs/calendar-architecture.md` + `event_link_test.dart`) : aussi `docs/liens-inter-apps.md` du dépôt méta |
| Lien de partage ouvert sans l'app (redirection Play Store), ou route de partage ajoutée à `appLinkRoute` | `app/web/store_redirect.js` + `tools/web/store_redirect.test.mjs` + `docs/groups-architecture.md` (§App Link) |
| Import iCal : contrat `private.ics_*`, lecture d'un flux, garde SSRF, écrans d'import | `docs/ics-architecture.md` + `supabase/tests/ics_test.sql` + tests Go de `worker/ics/` |
| Nouveau code d'échec de synchro | `ics_record_failure` (migration) + `FeedSyncError` + `feed_sync_labels.dart` + ARB FR/EN |
| Règle de visibilité, ou nouvelle lecture de rdv | `docs/architecture.md` §3 + `supabase/tests/visibility_test.sql` (+ `cross_group_busy_test.sql`) |
| Commande, publication ou réglage du bot Discord | `docs/discord-architecture.md` + `supabase/tests/discord_test.sql` + tests Go de `worker/discord/` ; puis `worker register-commands` si une commande change ; `/dispo` et MCP : `worker/slots/` suit `free_slots.dart` |
| Flux d'e-mail GoTrue ou réglage d'auth | gabarit FR+EN dans `supabase/templates/` + `config.toml` + `GOTRUE_*` de `deploy/docker-compose.prod.yml` + `docs/auth-architecture.md` ; une route d'auth qui envoie un e-mail ou lit un mot de passe passe par `worker/authgate/` + `agora.caddy` + `deploy/rehearsal/check.dart` |
| Outil MCP, porte d'un jeton d'assistant, consentement ou écran Assistant IA | `docs/mcp-architecture.md` + `supabase/tests/assistant_test.sql` + tests Go de `worker/assistant/` et `worker/authgate/` + `deploy/rehearsal/check.dart` + `app/web/assistant.html` (la page suit `assistant.Tools`) |
| Widget d'écran d'accueil (contenu, tailles, copie locale) | `docs/architecture.md` §7 + `test/src/features/home_screen_widget/` ; un champ de la copie change dans `widget_snapshot.dart` **et** `AgoraWidgetProvider.kt` ; donnée ajoutée à la copie : `confidentialite.html` |
| Domicile, « Y aller », service d'adresses ou temps de trajet | `docs/architecture.md` §7 et §10 + `supabase/tests/travel_settings_test.sql`, `travel_modes_test.sql` + `travel_test.dart`, `travel_candidates_test.dart`, `travel_flow_test.dart`, `travel_times_flow_test.dart`, `go_there_flow_test.dart` ; reste pour soi seul (ni groupes, ni créneaux, ni Discord, ni assistant) ; un nouvel hôte appelé par l'app : CSP de `agora.caddy` + `confidentialite.html` + `declarations-play.md` |
| Vérification humaine (CAPTCHA) : clé, page du widget, écrans concernés | `app/web/captcha.html` + `captcha_gate.dart` + `GOTRUE_SECURITY_CAPTCHA_*` de `deploy/docker-compose.prod.yml` + `docs/deployment.md` |
| Donnée collectée, sous-traitant, durée de conservation, ou effet de la suppression de compte | `app/web/legal/confidentialite.html` (les deux langues) — la page décrit le traitement réel, pas une intention |
| Étape de la feuille de route livrée | `docs/roadmap.md` (colonne État) |
| Mise en ligne, `deploy/`, fiche Play Store, ou identité visuelle | `docs/deployment.md` + `rehearse.sh` vert + `../INFRASTRUCTURE.md` (une fois en ligne) ; fiche : `app/store/` (scène rejouable par `tools/store/seed_demo.py`, images par `make_store_assets.py`, captures envoyées par `publish_screenshots.py`, réponses aux questionnaires dans `declarations-play.md` — Play les réexamine à chaque envoi) ; intro : la maquette `tools/mockups/agora_intro.html` fait foi, `gen_intro_jingle.py` et `intro_screen.dart` en sont les traductions — les trois `BATTUES` bougent ensemble ; envoi : incrémenter `version:` de `pubspec.yaml`, rebâtir l'AAB, puis `tools/release/publish_play.py --track alpha` (test fermé ; la production est hors de portée du compte de service) |
| Nouvel anti-pattern découvert | `docs/architecture.md` §11 |
| Changement de dépendance critique | Section III + `pubspec.yaml` / `go.mod` |

## VIII. Contexte de Session

- **Dernier focus** : widget d'écran d'accueil Android (jour, semaine, mois selon la taille), depuis une copie locale écrite par l'app.
- **Focus immédiat** : essai du widget sur un vrai téléphone, avec un agenda réel, depuis le test fermé.
