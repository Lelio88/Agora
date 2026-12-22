# Architecture d'Agora

Agora met en commun les agendas de plusieurs personnes : chacun garde le sien, que l'app saisit
ou importe (lien iCal), et le partage dans des groupes au niveau de détail qu'il choisit. Un bot
Discord, réglé depuis l'app, publie l'agenda d'un groupe et répond aux commandes.

La règle de vie privée vit **dans la base** (RLS + une fonction de résolution unique), pas dans
les clients : l'app et le worker lisent le même résultat, déjà masqué. Ce document est l'index ;
le périmètre et l'ordre de construction sont dans [`roadmap.md`](./roadmap.md).

## 1. Vue d'ensemble

```
┌──────────────────────────┐        ┌──────────────────────────────┐
│ App Flutter (Android+web)│        │ Discord                      │
│ features → supabase_flutter│      │ salons, commandes /agenda …  │
└────────────┬─────────────┘        └───────▲──────────────┬───────┘
             │ HTTPS : Auth (JWT), RPC,      │ REST          │ interactions
             │ PostgREST                     │ (messages)    │ HTTP signées
┌────────────▼─────────────┐        ┌───────┴──────────────▼───────┐
│ Supabase auto-hébergé    │        │ Worker Go                    │◄── assistant IA
│ GoTrue · PostgREST       │◄───────┤ iCal · RRULE · bot Discord   │    (MCP /mcp,
│ (serveur OAuth 2.1)      │ jeton  │ serveur MCP · garde d'auth   │     jeton OAuth)
└────────────┬─────────────┘ jugé   └───────┬──────────────┬───────┘
             │ SQL (rôle authenticated,     │ pgx direct    │ HTTPS sortant
             │ RLS appliquée)               │               ▼
┌────────────▼──────────────────────────────▼───┐   flux iCal des utilisateurs
│ Postgres                                       │   (Google, Outlook, iCloud)
│  public  : tables métier, RLS, RPC             │
│  private : URL iCal, helpers RLS,              │
│            resolve_group_agenda (visibilité)   │
└────────────────────────────────────────────────┘
```

| Dossier | Rôle |
|---|---|
| `app/` | App Flutter, feature-first sous `lib/src/features/<f>/{domain,data,application,presentation}` |
| `supabase/` | `config.toml` (pile locale, ports 553xx), `migrations/`, `tests/` (pgTAP) |
| `worker/` | Service Go : synchro iCal, dépliage des récurrences, bot Discord, passerelle et garde d'auth, serveur MCP des assistants IA |
| `docs/` | Cette architecture, ses annexes [`auth-architecture.md`](./auth-architecture.md) (comptes), [`calendar-architecture.md`](./calendar-architecture.md) (agenda, séries, worker), [`groups-architecture.md`](./groups-architecture.md) (groupes, invitations, agenda superposé, rdv de groupe et réponses), [`ics-architecture.md`](./ics-architecture.md) (import iCal), [`discord-architecture.md`](./discord-architecture.md) (bot Discord) et [`mcp-architecture.md`](./mcp-architecture.md) (assistants IA : OAuth, serveur MCP, portes fermées), et la feuille de route |

### Infrastructure partagée

| Package | Rôle |
|---|---|
| `app/lib/src/composition_root.dart` | Seul point (avec `main.dart`) qui importe les couches `data/` ; `prodOverrides` branche chaque `*RepositoryProvider` |
| `app/lib/src/supabase/` | `SupabaseConfig` : URL + clé lues au build, sans valeur par défaut ; `http` limité aux hôtes locaux ; `guardPostgrest` : erreurs PostgREST → `AppException` (messages stables des RPC) |
| `app/lib/src/config/` | `web_links.dart` : adresse de la version web (`AGORA_WEB_URL`, facultative) et lien d'invitation ; `discord_bot.dart` : lien d'installation du bot (`AGORA_DISCORD_APPLICATION_ID`, facultatif) |
| `app/lib/src/exceptions/` | `AppException` scellée (switch exhaustif des messages) ; `AsyncErrorLogger` transmet toute erreur de provider à `AppLogger` |
| `app/lib/src/logging/` | `AppLogger`, seule surface de journalisation (`dart:developer` par défaut) |
| `app/lib/src/routing/` | GoRouter, navigation par nom (`AppRoute` dans `app_route.dart`) ; `auth_redirect.dart` : règle de redirection pure, testée seule |
| `app/lib/src/device/` | `DeviceTimezone` : fuseau IANA de l'appareil (flutter_timezone), repli `Europe/Paris` |
| `app/lib/src/common_widgets/` | `SubmitButton` (désactivé pendant l'envoi), `FormErrorText`, `AsyncValueWidget` ; `agenda_view.dart` (vues kalender, barre, suivi de la plage chargée) ; `palette.dart` (couleurs des agendas et des membres) |
| `app/lib/src/localization/` | ARB : `app_fr.arb` de référence (avec descriptions), `app_en.arb` en traduction |
| `worker/internal/config/` | Configuration par variables d'environnement ; invalide = arrêt au démarrage |
| `worker/internal/httpx/` | Routes HTTP du worker : `/healthz`, `/discord/interactions` si la clé publique Discord est fournie, les routes de la passerelle et de la garde d'auth si `AGORA_AUTH_UPSTREAM` l'est, et `/mcp` (avec sa ressource protégée) si `AGORA_PUBLIC_API_URL` l'est aussi |
| `worker/authgate/` | Passerelle devant GoTrue : inscription, mot de passe oublié, renvoi, `/token` et `PUT /user` répondent pareil, et au même délai, qu'une adresse ait un compte ou non ; garde des routes de compte, qui refuse les jetons d'assistant IA — détail dans l'annexe auth |
| `worker/internal/bearer/` | Lecture, sans vérification, de la charge d'un jeton GoTrue (`client_id`) : ne sert qu'à refuser davantage |
| `worker/assistant/` | Serveur MCP des assistants IA : vérification du jeton par GoTrue, outils, stockage au nom du membre (bascule de rôle) — détail dans l'annexe MCP |
| `worker/slots/` | Créneaux communs, portage de `free_slots.dart` : `/dispo` et l'outil `creneaux_communs` |
| `worker/internal/database/` | Pools pgx : 4 connexions pour les tâches de fond, 2 à part pour les assistants IA (une rafale d'appels MCP n'affame pas le reste), ping au démarrage ; `Listen` : une connexion `LISTEN` dédiée, partagée par canaux (`agora_recurrence`, `agora_ics`), reconnexion avec repli |
| `worker/recurrence/` | Dépliage des séries : `Expand` (pur), `Service`, `PgStore` — détail dans l'annexe agenda |
| `worker/ics/` | Relecture des flux iCal : garde SSRF, téléchargement borné, lecture go-ical, `Service`, `PgStore` (fonctions `private.ics_*`) — détail dans l'annexe iCal |
| `worker/discord/` | Bot Discord : interactions signées, commandes, créneaux (`/dispo`), récaps et rappels, inscription des commandes, `PgStore` (fonctions `private.discord_*`) — détail dans l'annexe Discord |
| `worker/vendor/` | Dépendances vendorisées (`go mod vendor`) : build hors ligne, version exacte relue |

### Règles de couplage

| Couche (app) | Peut importer | Ne doit jamais importer |
|---|---|---|
| `domain/` | Dart pur, autres `domain/` | Flutter, Riverpod, Supabase, `data/` |
| `application/` | `domain/` | `data/`, `presentation/` |
| `data/` | `domain/`, `supabase_flutter` | `presentation/` |
| `presentation/` | `application/`, `domain/` | `data/` |
| feature A | `application/` d'une autre feature (et les types de domaine qu'elle rend) | ses `data/` ou `presentation/` : un écran d'une autre feature s'ouvre par **nom de route** (le routeur, et l'accueil qui compose les onglets, sont les seuls à importer les écrans de plusieurs features) |

Côté base, le worker lit les rdv d'autrui **uniquement** par `private.resolve_group_agenda` (§3).

## 2. Modèle de données

Migration de référence : `supabase/migrations/20260921120000_core_schema.sql`.

| Table | Contenu | Écrite par |
|---|---|---|
| `profiles` | nom affiché, avatar, fuseau IANA, langue (`fr`/`en`) | trigger d'inscription, puis l'utilisateur |
| `groups` | nom, description | `create_group()` ; admins pour renommer |
| `group_members` | rôle (`owner`/`admin`/`member`) **et `share_level`**, le partage choisi pour ce groupe | `create_group()`, `join_group()` ; chacun règle son `share_level` |
| `group_invites` | code de 8 caractères, expiration (nulle pour l'invitation d'un jumeau), nombre d'usages | `create_invite()` (tout membre) ; `twin_group()` |
| `group_twins` | jumeau du groupe dans une autre app (Arpente, DewDrop ; un par app) : son code d'entrée (nul = en attente) et l'invitation donnée à l'autre app | `twin_group()` (admins) ; défait avec son invitation — voir [`groups-architecture.md`](./groups-architecture.md) §Jumelage |
| `calendars` | agenda d'une personne **ou** d'un groupe ; `kind` = `native` ou `ics` ; `visibility` ; `contact` (l'agenda d'un proche, à soi seul) et `contact_user_id` (le co-membre que ce proche désigne, lien connu du seul propriétaire) ; plusieurs par personne | l'utilisateur ; `add_ics_calendar()` ; `link_contact()`, `create_member_contact()` ; suppression par `delete_calendar()` |
| `profile_links` | lien de profil : code de 8 caractères, nom, niveau (`details`/`busy`), agendas partagés (`calendar_ids`, nul : tous) ; vingt au plus par membre ; **lisible et supprimable de son seul propriétaire** — voir [`calendar-architecture.md`](./calendar-architecture.md) §Lien de profil | `create_profile_link()` ; le propriétaire supprime |
| `calendar_preferences` | affichage **par personne** : agenda masqué dans sa propre vue (pas de la vie privée) | l'utilisateur |
| `private.calendar_feeds` | **URL iCal (secret)**, ETag, compteur d'échecs | `add_ics_calendar()`, puis le worker |
| `events` | rdv : horaires, `all_day`, `timezone`, `rrule`, `exdates`, `visibility` ; `series_id` + `recurrence_id` pour une occurrence modifiée ; `source_uid` pour l'iCal | l'utilisateur (natif) ; le worker (iCal) |
| `event_occurrences` | occurrences dépliées des rdv **récurrents** | le worker seul (rôle `agora_worker`) |
| `event_responses` | réponse d'un membre à un rdv de groupe (présent / peut-être / absent), par instance : `occurrence_start` pour une occurrence de série | `respond_to_event()` seul ; lisible des membres du groupe |
| `series_expansions` | horodatage du dernier dépliage **qui a changé** une série : signal temps réel pour l'app | le worker seul |
| `discord_channels` | salon Discord relié à un groupe, et réglages des récaps et rappels | `/relier` (worker) ; admins pour régler et délier — voir [`discord-architecture.md`](./discord-architecture.md) |
| `travel_settings` | domicile (libellé et point d'une adresse IGN), départ de « Y aller » et des temps de trajet ; mode préféré (`auto`/`car`/`walk`), trajets dans l'agenda ; une ligne si un domicile est posé, **lisible de sa seule personne** : ni co-membres, ni worker, donc ni Discord ni assistant | l'utilisateur (upsert, effacement) |
| `event_travel_modes` | mode choisi par une personne pour un rdv ou une série (`car`/`walk`/`none`), sur un rdv qu'elle voit ; oublié quand elle quitte le groupe du rdv. Les durées ne sont jamais stockées | l'utilisateur (upsert) |

- **Inscription** : `private.handle_new_user` crée le profil et un agenda natif « Agenda ». Le nom
  vient des métadonnées du fournisseur (`display_name`, `full_name`, `global_name` Discord,
  `name`), puis « Membre ». Jamais de l'e-mail. La langue (`fr`/`en`) et le fuseau viennent des
  métadonnées `locale` et `timezone` s'ils sont valides, sinon `fr` et `Europe/Paris` : une valeur
  invalide ne fait jamais échouer une inscription.
- **Récurrences** : un rdv ponctuel se lit dans `events` ; un rdv récurrent se lit par ses
  `event_occurrences`, jamais par sa date d'origine. Le worker est la **seule** implémentation des
  RRULE (application, iCal, `/dispo` lisent tous le même dépliage). Une occurrence modifiée est un
  rdv à part rattaché à sa série (`series_id`, `recurrence_id`) ; une occurrence supprimée est
  une exception (`exdates`). Pas de fréquence infra-journalière (contrainte `CHECK`). Détail :
  [`calendar-architecture.md`](./calendar-architecture.md).
- **Proche relié à un membre** (`20261008120000_contact_member.sql`) : le lien ne se pose que
  vers un co-membre (`not_a_co_member`), un seul proche par membre (index unique partiel), et
  ne s'écrit que par RPC. Le nom du proche suit le profil du membre (trigger
  `private.follow_contact_name` sur `profiles`) **tant qu'ils partagent un groupe** ; hors de
  tout groupe commun, délié ou compte supprimé (`on delete set null`), il garde le dernier.
- **Clé de synchro iCal** : index unique partiel `(calendar_id, source_uid, recurrence_id)
  WHERE source_uid IS NOT NULL`. S'il n'était pas partiel, deux rdv natifs d'un même agenda
  entreraient en collision.

## 3. Règle de visibilité — le cœur métier

Pour un rdv **personnel** vu depuis un groupe, le niveau effectif est le **plus restrictif** de
trois réglages, avec l'ordre `details` < `busy` < `invisible` (d'où `greatest()` en SQL). Un rdv
de l'**agenda d'un proche** (`calendars.contact`) ne sort jamais vers un groupe, pas même vers son
propriétaire, à qui la règle rend sinon ses propres rdv en détail :

| Réglage | Où | Valeurs |
|---|---|---|
| Partage du membre pour ce groupe | `group_members.share_level` | `details`, `busy` (défaut), `invisible` |
| Agenda | `calendars.visibility` | hérite (null), `busy`, `invisible` |
| Rdv | `events.visibility` | hérite (null), `busy`, `invisible` |

| Niveau effectif | Ce que voient les autres membres | `/dispo` |
|---|---|---|
| `details` | titre, lieu, identifiant du rdv | créneau pris |
| `busy` | un créneau « occupé » : **ni titre, ni lieu, ni identifiant** | créneau pris |
| `invisible` | rien | créneau **libre** |

- Le propriétaire voit toujours ses propres rdv en détail.
- Les rdv d'un **agenda de groupe** sont en détail pour tous les membres. Un agenda de groupe n'a
  pas de réglage de visibilité (contrainte `CHECK`).
- **Rdv d'un autre groupe** auquel un membre a répondu « présent » : il le rend `busy` ici,
  **jamais plus** (le détail appartient à l'autre groupe), dans la limite de son `share_level`
  pour ce groupe (`invisible` : rien). Lui seul le voit en détail. « Peut-être » et « absent »
  ne prennent pas le créneau.
- Agenda et rdv ne peuvent que **restreindre** : `details` y est interdit (contrainte `CHECK`).
- **Discord** : l'audience d'un salon déborde du groupe, donc les rdv personnels y sont plafonnés
  à `busy`. Les rdv de groupe restent en détail.

**Deux chemins de sortie, et deux seulement.** Le détail d'un rdv personnel n'atteint quelqu'un
d'autre que son propriétaire que par `private.resolve_group_agenda(groupe, lecteur, de, à,
plafond)` — la lecture en direct — ou par la **copie d'un lien de profil**
(`private.copy_profile_events`, voir `calendar-architecture.md` §Lien de profil), faite une fois
à l'ouverture du lien, au niveau du lien plafonné par les mêmes réglages d'agenda et de rdv. Pour
la lecture en direct :
- l'app l'appelle via `public.group_agenda()` (membre obligatoire, plage ≤ 93 jours, plafond
  `details`) ;
- le worker l'appelle en direct (lecteur `null`, plafond `busy` pour un salon Discord) ;
- le serveur MCP l'appelle par `group_agenda()`, **au nom du membre** (bascule de rôle) :
  l'assistant voit ce que l'app montrerait au membre, détails compris de qui partage « Tout ».
  Pas de plafond `busy` comme pour Discord : l'audience d'un salon déborde du groupe, celle de
  l'assistant est le membre lui-même. Choix assumé, signalé sous le niveau « Tout » et dans la
  politique de confidentialité.

La page d'un proche relié à un membre montre ce que ce membre partage : l'app réunit les
`group_agenda()` des groupes communs (`memberAgendaProvider`), sans nouvelle lecture côté
serveur — elle n'y voit rien de plus qu'en ouvrant chacun de ces groupes.

Les tables `events` et `event_occurrences` ne sont lisibles en direct que par le propriétaire,
ou par les membres pour un agenda de groupe. **Toute nouvelle façon de lire des rdv doit passer
par cette fonction** — ou reprendre exactement sa règle de niveau, avec son test pgTAP, comme la
copie d'un lien de profil — sinon elle contourne les réglages de vie privée.

### Flux typique : `POST /rest/v1/rpc/group_agenda`

1. L'app envoie `{p_group_id, p_from, p_to}` avec le JWT de session et la clé publique.
2. PostgREST vérifie le JWT, passe en rôle `authenticated` et expose ses claims
   (`auth.uid()` = `sub`).
3. Postgres contrôle le droit `EXECUTE` sur `public.group_agenda` : `anon` est refusé (`42501`).
4. `group_agenda` (`SECURITY DEFINER`) vérifie l'appartenance au groupe (`not_a_member`,
   `42501`) et la plage (`invalid_range`, `22023`).
5. `private.resolve_group_agenda` joint membres → agendas → rdv, et membres → réponses
   « présent » aux rdv d'autres groupes, calcule le niveau effectif de chaque rdv, déplie les récurrents par `event_occurrences`, écarte les `invisible` et vide
   titre, lieu et identifiant des `busy`.
6. PostgREST sérialise les lignes en JSON : l'app ne reçoit jamais ce qu'elle ne doit pas voir.

## 4. Droits d'accès

- **Tout fermé, puis ouvert au plus juste** : la migration révoque tout à `anon` et `authenticated`,
  puis accorde colonne par colonne. `anon` n'a accès à rien. La base accorde pourtant par défaut
  tous les droits sur une table neuve (`TRUNCATE` compris, qui échappe à la RLS) : `event_responses`
  les avait gardés jusqu'à `20261006120000_public_grants.sql`, qui ferme aussi ces défauts pour les
  tables et séquences futures. `public_grants_test.sql` refuse tout droit à `anon` sur `public`, et
  tout `TRUNCATE`, `TRIGGER` ou `REFERENCES` à `authenticated`.
- **Écritures sensibles par RPC `SECURITY DEFINER`** (`search_path = ''`) : `create_group`,
  `create_invite`, `join_group`, `add_ics_calendar`, `set_event_visibility`, `link_contact`,
  `create_member_contact`, `create_profile_link`, `import_profile`. Postgres donnant
  `EXECUTE` à `PUBLIC` sur toute nouvelle fonction, chaque fonction est révoquée puis accordée
  explicitement.
- **Pas d'escalade de rôle** : seul `share_level` est modifiable dans `group_members`. Le rôle ne
  change pas en direct.
- **Helpers RLS** dans `private` (`is_group_member`, `is_group_admin`, `is_group_owner`,
  `shares_group_with`, `can_read_calendar`, `can_add_event`, `can_edit_event`) : `SECURITY DEFINER`
  pour éviter la récursion RLS sur `group_members`. Le schéma `private` n'est pas exposé par l'API,
  mais `authenticated` y a USAGE : **toute table de `private` porte la RLS**, sans politique, pour
  qu'un GRANT ajouté par mégarde n'ouvre rien (`private_schema_test.sql`). Les fonctions
  `SECURITY DEFINER` qui les lisent, propriétaires des tables, n'y sont pas soumises.
- **Anti-énumération** : un code d'invitation inconnu, expiré ou épuisé renvoie la même erreur
  (`invite_invalid`) ; de même un lien de profil inconnu ou supprimé (résultat nul), avec un débit limité à dix échecs par
  heure (`rate_limited`).
- Le propriétaire d'un groupe ne peut pas le quitter sans l'avoir transmis. Un admin exclut les
  simples membres.
- **Bascule de rôle du worker** : `agora_worker` peut endosser `authenticated` (`SET LOCAL ROLE`
  + claims `{sub}` dans la même transaction) **sans en hériter les droits** — hors bascule, il ne
  lit toujours pas un titre. C'est ainsi que le serveur MCP agit au nom d'un membre, par la RLS et
  les RPC de l'application ([`mcp-architecture.md`](./mcp-architecture.md)).
- **Le jeton d'un assistant IA ne vaut que pour `/mcp`** : PostgREST le refuse (pré-requête
  `private.refuse_assistant_tokens`, 403 `assistant_forbidden`), le temps réel ne lui montre rien
  (politiques `RESTRICTIVE … to authenticated` sur les tables publiées), et GoTrue le refuse sur
  toute route qui reçoit un jeton (garde du worker, liste d'admission). On le reconnaît à son claim `client_id`.

## 5. Agendas iCal

Détail complet : [`ics-architecture.md`](./ics-architecture.md). Invariants :

- L'utilisateur colle l'adresse iCal secrète de son agenda (Google, Outlook, iCloud).
  `add_ics_calendar()` accepte `https://` et `webcal://` (réécrit en `https://`) et limite chaque
  personne à 10 flux.
- **L'URL est un secret** : elle vit dans `private.calendar_feeds`, qu'aucun client ne lit, même
  pas son propriétaire. Elle ne sort que vers le worker (`private.ics_due_feeds`), qui ne la
  journalise jamais et n'enregistre un échec que par un code connu.
- **Le worker n'écrit les rdv importés que par `private.ics_apply`**, en une transaction ; il n'a
  aucun droit direct sur les tables. Relecture toutes les 30 minutes (bail de 10 min entre
  instances), délai croissant après un échec, `ETag`/`Last-Modified` pour un flux inchangé.
- **Le worker protège contre le SSRF** sur l'adresse **résolue**, à chaque connexion, redirections
  comprises (un contrôle de l'URL seule laisserait passer le DNS rebinding). Réponse bornée en
  taille et en durée, flux borné en nombre de rdv.
- **La synchro n'écrase jamais `events.visibility`** : un rdv importé masqué reste masqué après
  relecture. L'upsert porte sur la clé `(calendar_id, source_uid, recurrence_id)`.
- L'état de synchro (`last_synced_at`, `sync_error`) est écrit dans `calendars`, publiée en temps
  réel : l'app le montre, et propose « Synchroniser maintenant » (`sync_calendar_now`).

## 6. Bot Discord

Détail complet : [`discord-architecture.md`](./discord-architecture.md). Invariants :

- **Interactions en HTTP** : Discord appelle le worker (`/discord/interactions`), qui vérifie la
  signature Ed25519 avant toute lecture en base. Il n'y a pas de connexion permanente à la
  passerelle. Récaps et rappels partent par l'API REST, avec le jeton du bot.
- **Commandes** : `/relier`, `/delier`, `/agenda`, `/dispo`. Chaque réponse est visible du seul
  demandeur, qui doit avoir relié son compte Discord. On ne lui montre que ce que l'app lui
  montrerait : lecteur = lui, plafond `details`.
- **Récaps et rappels publics** : rdv personnels plafonnés à `busy` (voir §3). Les rappels ne
  portent que sur les rdv du groupe.
- **Liaison du compte Discord** : identité Supabase du fournisseur `discord`, obtenue par
  `linkIdentity` depuis le profil (`enable_manual_linking = true`). L'identifiant Discord se lit
  dans `auth.identities` : aucune table en double.
- **Liaison d'un salon** : un code d'admin créé dans l'app, puis tapé dans le salon (`/relier`)
  par quelqu'un qui peut gérer ce salon. Le compte Discord de cette personne doit être celui
  d'un admin du groupe.
- **Réglage dans l'app** (menu du groupe → Salon Discord) : fréquence, jour et heure du récap,
  délai des rappels, pour chaque groupe.

## 6 bis. Assistants IA (serveur MCP)

Détail complet : [`mcp-architecture.md`](./mcp-architecture.md). Invariants :

- **Le jeton d'un assistant ne vaut que pour `/mcp`** : PostgREST, le temps réel et les routes de
  compte de GoTrue le refusent (§4). Le serveur OAuth est celui de GoTrue ; jamais le scope
  `openid` (HS256).
- **Le serveur agit au nom du membre** (bascule de rôle, claims sans `client_id`) : mêmes RLS,
  RPC et règle de visibilité que l'app. GoTrue juge chaque jeton (`GET /user`) : une révocation
  coupe aussitôt.
- **Sept outils**, dont trois écritures (créer un rdv, le proposer au groupe, y répondre), jamais
  de modification ni de suppression, plafonnées à 20 par heure et par membre (dont 5 propositions
  au groupe).
  pas : un groupe, un agenda ou un membre ambigu est refusé avec les choix possibles.

## 7. Application Flutter et comptes

Détail complet : [`auth-architecture.md`](./auth-architecture.md). Invariants :

- **E-mail + mot de passe confirmés par un code à 6 chiffres** (jamais un lien), valable
  15 minutes ; même principe pour le mot de passe oublié, qui vérifie **toujours** le code.
- **Anti-énumération** : compte inconnu, mauvais mot de passe et compte non confirmé avec un
  mauvais mot de passe donnent tous `invalid_credentials`. Seule l'inscription dit « un compte
  existe déjà » (choix assumé).
- **Le routeur navigue, pas l'écran**, après une connexion réussie ; `/reset-password` reste
  ouvert aux deux états ; `AuthScaffold(busy:)` neutralise l'écran pendant une action.
- **La langue du profil pilote l'app et les e-mails** (recopiée dans `raw_user_meta_data` par
  `private.sync_profile_locale`) ; **tous** les gabarits GoTrue sont surchargés, bilingues.
- **Ce que la suppression laisse** : les rdv proposés à un groupe lui restent. Le dialogue les
  liste et propose de les effacer d'abord (`my_proposed_group_events`,
  `delete_my_proposed_group_events`) — après, personne n'en aurait plus le droit.
- **Suppression du compte** par `delete_my_account()` : groupes possédés transmis (admin puis
  membre le plus ancien, groupe vide supprimé), tout le reste en cascade. Une session dont
  l'utilisateur n'a plus de profil est fermée (compte supprimé depuis un autre appareil).

### Architecture de l'app

- Riverpod **sans génération de code** (providers écrits à la main), comme DewDrop : la
  génération de code entrait en conflit avec freezed 3. GoRouter avec routes nommées (`AppRoute`).
- **Composition root** : chaque `*RepositoryProvider` lève `UnimplementedError` tant qu'il n'est
  pas surchargé dans `prodOverrides`, et le test de démarrage monte l'app sous `prodOverrides`.
  Après toute modification de cette liste : hot **restart**, pas hot reload.
- **Configuration** : `--dart-define-from-file=config/<env>.json` (`SUPABASE_URL`,
  `SUPABASE_PUBLISHABLE_KEY`, et `AGORA_WEB_URL` facultative pour les liens d'invitation). Aucune
  valeur par défaut : une URL sans clé fait échouer le démarrage, au lieu des 401 muets d'une
  clé retombée sur celle du poste local.
- **Assistants IA** (`features/assistant/`) : l'écran de consentement (`/oauth/consent`, web
  seulement) et l'écran « Assistant IA » de l'onglet Moi (accès accordés à retirer, puis
  l'adresse du connecteur) — détail dans [`mcp-architecture.md`](./mcp-architecture.md).
- **« Y aller »** (`features/directions/`) : sur la fiche d'un rdv enregistré qui a un lieu, un
  lien vers l'app d'itinéraire en transports (Citymapper avec l'heure d'arrivée, Google Maps,
  ou `geo:` sur Android). Aucun calcul d'itinéraire. Le départ est pré-rempli par le domicile
  (`travel_settings`) ; champ vide (« Depuis ma position »), l'app d'itinéraire part de la
  position du téléphone, qu'Agora ne demande pas. Une autre adresse tapée n'est pas gardée.
- **Trajets** (Moi → Trajets, même feature) : le domicile se choisit parmi les suggestions du
  service d'adresses de l'IGN (`data.geopf.fr/geocodage`, sans clé, France seulement), appelé
  **depuis l'app** après une pause de la frappe, sans relance automatique d'une recherche ratée.
  `IgnAddressSearch` ne laisse sortir que des `AppException`, sans le texte cherché.
- **Temps de trajet** : voiture et marche, par l'itinéraire de l'IGN (`navigation/itineraire`,
  sans trafic), **pour soi seul** — ni groupes, ni créneaux communs, ni Discord, ni assistant.
  Le lieu d'un rdv (texte libre) n'est retenu que si le texte nomme sa commune ou son code
  postal (`mentionsPlace`) ; un point recalé à plus de 500 m (hors de France) ne fait pas de
  trajet (`isNear`). Le domicile part arrondi au millième de degré. Mode : choix du rdv, sinon
  réglage ; automatique = à pied jusqu'à 15 min, sinon voiture. Lieux et durées se gardent en
  mémoire (`placeProvider`, `routeDurationProvider`) ; `IgnRouteTimes` sert un appel à la fois.
  Sur la fiche : les deux durées, le mode retenu, l'heure de départ, le lieu reconnu (`TravelTimes`).
  Dans l'agenda : une bande avant chaque rdv de la page visible (`TravelEvent`, `travel_strip.dart`),
  en vues jour et semaine, et pour les deux semaines qui viennent en planning, pour les rdv perso ou importés et les rdv de groupe où l'on a
  répondu présent ou peut-être (`needsTravel`). Un rdv qui suit, le même jour, un rdv à la même
  adresse n'a pas de bande : on y est déjà (`followUpsAtSamePlace`).
- **Accueil** : trois onglets — Agenda, Social (dates à retenir des proches, proches, groupes ;
  un bouton « Ajouter » pour un proche, un groupe ou un code), Moi (profil et réglages).
  Proches : voir [`calendar-architecture.md`](./calendar-architecture.md) ; groupes et
  invitations : [`groups-architecture.md`](./groups-architecture.md).
- **Langues** : repli sur le français pour une langue d'appareil non prise en charge.
- **Android** : `INTERNET` déclarée dans le manifeste principal (le gabarit Flutter ne la met que
  dans les manifestes debug/profile) ; `applicationId` `app.agora`.

### Widget d'écran d'accueil (Android)

Un seul widget, redimensionnable : petit = le jour, large = les sept prochains jours, grand = le
mois. Feature `home_screen_widget`, plus `android/.../widget/AgoraWidgetProvider.kt`.

- **L'app écrit, le widget dessine.** `widgetPublicationProvider` prépare en JSON la grille de ce
  mois et du suivant (heures, libellés et langue déjà calculés) ; le Kotlin choisit le jour courant.
  Aucun accès au serveur ni session dans le code natif : un jeton rafraîchi à deux endroits
  déconnecterait le membre. En contrepartie, un rdv ajouté par quelqu'un d'autre n'apparaît qu'à
  l'ouverture suivante de l'app.
- **Vie privée.** La copie ne contient que ce que l'app affiche (`my_agenda()` moins les agendas
  masqués). Elle n'existe que si un widget est posé, s'efface à la déconnexion et reste hors des
  sauvegardes (`res/xml/backup_rules.xml`, `data_extraction_rules.xml`).
- Le widget se redessine aussi toutes les 30 min : le jour change sans ouvrir l'app.

## 8. Patterns imposés

- **Migrations immuables** : une migration déjà appliquée en prod n'est **jamais** modifiée. Pour
  corriger, créer une nouvelle migration (`supabase migration new <slug>`). L'outil marque les
  fichiers joués et ne les rejoue pas : une retouche créerait une divergence silencieuse entre
  environnements.
- **Toute table** : RLS activée, `revoke all` puis GRANT par colonne, politiques nommées en
  français (« events: créer »).
- **Toute fonction** : `set search_path = ''`, noms qualifiés (`public.`, `private.`), `revoke
  execute ... from public, anon` puis accord explicite. Erreurs levées avec un message stable en
  anglais (`not_a_member`, `invite_invalid`), que l'app traduit.
- **Commentaire-doc en tête** de chaque fichier Dart (`library;`), package Go et migration :
  ce que fait le fichier, les choix non évidents, les invariants.

## 9. Stratégie de test

| Brique | Outil | Ce qui est couvert |
|---|---|---|
| Schéma | pgTAP (`supabase test db`) | `visibility_test.sql` : chaque niveau, le plafond Discord, la lecture directe interdite ; `cross_group_busy_test.sql` : rdv acceptés dans d'autres groupes (« occupé » au plus) ; `groups_test.sql` : inscription, groupes, invitations, droits d'écriture, iCal ; `ics_test.sql` : contrat du worker iCal (secret, bail, application, échecs) ; `profile_test.sql` : langue et fuseau à l'inscription, fuseau validé, langue recopiée pour les e-mails ; `discord_test.sql` : liaison d'un salon, lectures du bot au nom du demandeur, plafond des récaps, rappels uniques ; `assistant_test.sql` : bascule de rôle du worker sans héritage, jeton d'assistant refusé par PostgREST et le temps réel ; `contact_member_test.sql` : lien d'un proche à un co-membre seulement, au seul propriétaire, nom suivi dans un groupe commun |
| App | `flutter_test` | unités (règles de saisie, traduction des erreurs GoTrue, redirection, messages exhaustifs, `RecurrenceRule`) ; providers et services de l'agenda et des agendas sur faux dépôts ; parcours complets par `AgoraRobot` sous faux dépôts (comptes, profil, agenda : création, série, portée occurrence/série, suppression, vues, glisser-déposer ; fiche de lecture d'un rdv, vue mois d'un téléphone, agendas affichés ; « Mes agendas » ; import iCal, état de synchro, rdv importé ; onglet Social, page d'un proche, ses formulaires courts et son lien à un membre ; Google dans Moi → Connexions ; jours, rythme et fin d'une répétition) ; branchement de `prodOverrides` |
| Worker | `go test -race` | tests table-driven (`t.Run(tt.name, …)`) : dépliage (DST, exceptions, bornes), service sur faux stockage, `Run` avec notifications ; iCal : garde SSRF, téléchargement contre un serveur TLS `httptest` (codes, 304, redirections, taille, délai), lecture (fuseaux, séries, annulations, fenêtre, bornes), service sur faux stockage et faux téléchargeur ; `-tags integration` : `PgStore` (récurrences, iCal, Discord) et `Listen` contre la pile locale (`AGORA_TEST_DATABASE_URL`, `AGORA_TEST_ADMIN_URL`) |

- **Scénario pgTAP canonique** : fixtures insérées en `postgres`, puis `set local role
  authenticated` + `set local request.jwt.claims = '{"sub": …}'` pour agir en tant qu'un membre, et
  `reset role` pour vérifier côté serveur. Chaque fichier tourne dans une transaction annulée.
- **Riverpod 3 relance les providers en échec** : un test d'erreur crée son conteneur avec
  `retry: (_, _) => null`, sinon `.future` ne se termine jamais.
- **Fakes plutôt que mocks** pour le code du projet (`test/helpers/fakes.dart`), et un robot
  (`test/helpers/agora_robot.dart`) qui monte l'app entière et porte tous les sélecteurs. Les
  écrans exposent des `ValueKey` (`AuthKeys`, `ProfileKeys`, `HomeKeys`) : les tests ne dépendent
  pas des libellés traduits.
- **Mise en ligne répétée en local** : `sh deploy/rehearsal/rehearse.sh` monte la pile de prod
  (compose, rôles, migrations, vhost Caddy) et la parcourt de bout en bout
  ([`deployment.md`](./deployment.md)).
- **Parcours réel sur le web** : `flutter build web --dart-define-from-file=config/local.json`,
  servir `build/web`, puis piloter avec Playwright. Flutter dessine sur un canvas ; cliquer
  `flt-semantics-placeholder` active l'arbre d'accessibilité, qui expose champs et boutons par
  leur libellé. Les codes se lisent dans Mailpit.

## 10. Hébergement et dépendances externes

| Service | Usage | Référence |
|---|---|---|
| Supabase auto-hébergé (Hetzner, serveur partagé) | Auth, API, Realtime, Postgres ; `api.agora.heianenterprise.com`, sans Kong (Caddy route et répond au CORS) | [`deployment.md`](./deployment.md) |
| Worker (conteneur) | iCal, récurrences, Discord, passerelle et garde d'auth, serveur MCP (`/mcp`) ; **`mem_limit` obligatoire** (pic nocturne d'Ollama sur ce serveur) ; se connecte en `agora_worker`, dont le mot de passe est posé par `deploy/migrate.sh` | [`deployment.md`](./deployment.md) |
| App web | `agora.heianenterprise.com`, servie par Caddy ; sert aussi de lien web de suppression du compte pour le Play Store | [`deployment.md`](./deployment.md) |
| Brevo | e-mails d'authentification, `no-reply@heianenterprise.com` | `../docs/brevo-email-guide.md` |
| Discord | application + bot : clé publique (signature), jeton du bot ; OAuth pour relier un compte (identité seule, scope `identify`) | portail développeurs Discord, [`discord-architecture.md`](./discord-architecture.md) |
| Google OAuth | connexion (identité seule, sans accès à l'agenda) : câblée, désactivée | console Google Cloud |
| Géoplateforme de l'IGN | adresses du domicile et lieux des rdv (géocodage, 50 requêtes/s par IP), temps de trajet en voiture et à pied (itinéraire, 5 requêtes/s par IP), appelés depuis l'app (CSP `connect-src` du web) ; public, sans clé ; attribution affichée dans Moi → Trajets | `cartes.gouv.fr` (guides de la Géoplateforme) |

Secrets : coffre `../.agora-secrets/`, jamais dans ce dépôt, qui est public. Carte du serveur :
`../INFRASTRUCTURE.md`.

**`config.toml` ne règle que la pile locale.** En prod, GoTrue lit ses réglages dans ses
variables d'environnement, nommées une à une dans `deploy/docker-compose.prod.yml`, et charge les
gabarits **par URL** : un réglage d'auth se change aux deux endroits, un oubli ramenant le défaut
de GoTrue sans erreur (lien au lieu de code, e-mail en anglais). Un **CAPTCHA**
(`GOTRUE_SECURITY_CAPTCHA_*`) sur l'inscription, la connexion et la réinitialisation bornera la
force brute des codes depuis de nombreuses adresses ; il ne s'active qu'avec l'app qui envoie son
jeton. Pile, pièges, première installation et répétition locale :
[`deployment.md`](./deployment.md).

## 11. Anti-patterns à éviter

- ❌ Lire des rdv d'autrui ailleurs que par `resolve_group_agenda` (contourne la vie privée).
- ❌ Accorder une table à `authenticated` en entier « pour simplifier » : les droits se donnent
  colonne par colonne.
- ❌ Un index unique sur `source_uid` sans clause `WHERE source_uid IS NOT NULL` : un seul rdv
  natif possible par agenda.
- ❌ Déplier une RRULE ailleurs que dans le worker (deux implémentations finissent par diverger).
- ❌ Ouvrir à GoTrue en direct une route qui envoie un e-mail ou vérifie un mot de passe, ou
  activer une fonction d'auth (lien magique, changement d'adresse) sans passer par
  `worker/authgate/` : GoTrue y trahit par la réponse ou sa durée qu'une adresse a un compte.
- ❌ Lire la ligne maîtresse d'une série pour l'afficher : l'agenda se lit par `my_agenda()`.
- ❌ Un upsert sur `(series_id, recurrence_id)` : l'index est partiel, Postgres le refuse comme
  cible d'`ON CONFLICT` — passer par `replace_occurrence`.
- ❌ Publier en temps réel une table dont la clé primaire porte une donnée privée, ou passer une
  table publiée en `REPLICA IDENTITY FULL` : Realtime diffuse les `DELETE` à **tous** les abonnés
  sans appliquer la RLS (d'où `event_occurrences` non publiée).
- ❌ Une colonne non qualifiée dans la sous-requête d'une politique RLS : si la table interrogée a
  une colonne homonyme (`events.series_id`), c'est elle qui est lue.
- ❌ `toLocal()` sur un rdv journée entière : c'est une date de calendrier, lue sur ses composants
  UTC (`AgendaItem.localStart`).
- ❌ Lire une série hors du verrou de série avant d'en réécrire les occurrences, ou effacer une
  occurrence dépliée sans prendre ce verrou (`private.lock_series`).
- ❌ Réécrire la ligne maîtresse d'une série avec les dates d'une de ses occurrences : passer par
  `update_series`, qui décale la série.
- ❌ Bâtir le brouillon d'une occurrence modifiée sans la règle de sa série (`my_agenda` la fournit).
- ❌ Enregistrer un rdv ponctuel avant de recopier ses changements sur ses semblables : renommé,
  il n'en a plus (`update_similar_events` d'abord, qui les cherche sur le rdv enregistré).
- ❌ Supprimer un agenda autrement que par `delete_calendar` (le dernier agenda natif doit rester).
- ❌ Régler le partage d'un membre après `join_group` au lieu de le passer à `join_group` : le
  groupe verrait « occupé » le temps de l'écart.
- ❌ Dire pourquoi un code d'invitation est refusé (inconnu, expiré, épuisé) : même erreur pour tous.
- ❌ Importer une feature depuis une autre : ce qui sert à deux features (vues d'agenda, palette,
  traduction d'erreurs) vit dans `common_widgets/` ou `supabase/`.
- ❌ Se fier à la RLS seule pour un changement de propriétaire ou d'agenda : sur la ligne
  d'arrivée, `can_edit_event` ne regarde pas le créateur quand on possède l'agenda cible
  (d'où `check_event_move`).
- ❌ Confondre `calendar_preferences.hidden` (affichage perso) et `calendars.visibility` (vie privée).
- ❌ Suivre telle quelle la plage visible de kalender pour charger l'agenda (la vue planning
  continue publie sa plage totale : rechargement sans fin).
- ❌ Écrire `events.visibility` depuis la synchro iCal.
- ❌ Afficher, journaliser ou renvoyer une URL iCal.
- ❌ Confier un flux au décodeur de go-ical sans `withinDecoderLimits` ni `recover` : il panique
  sur certaines lignes et peut tourner des heures sur un paramètre géant.
- ❌ Contrôler le SSRF sur l'URL seule plutôt que sur l'adresse résolue au moment de la connexion.
- ❌ Croire le géocodage d'un lieu en texte libre : l'IGN trouve presque toujours quelque chose
  (« Bureau » → un lieu-dit du Maine-et-Loire). Un lieu ne compte que si le texte nomme sa
  commune ou son code postal (`mentionsPlace`).
- ❌ Prendre une durée de l'itinéraire IGN sans comparer les points renvoyés aux points demandés :
  il recale sur la frontière, sans erreur, un point hors de France (`isNear`).
- ❌ Donner une valeur par défaut à `SUPABASE_URL` ou à sa clé.
- ❌ Ajouter un flux d'e-mail GoTrue sans son gabarit bilingue : il partirait en anglais.
- ❌ Naviguer soi-même après une connexion réussie : c'est au routeur de le faire, sur
  l'événement de session.
- ❌ Écrire l'état d'un contrôleur après un `await` sans vérifier `ref.mounted`.
- ❌ Une politique qui teste le claim `client_id` sans `to authenticated` : elle viserait aussi
  `agora_worker`, qui n'a pas l'USAGE sur `auth`, et arrêterait le dépliage des séries.
- ❌ Ajouter une route de compte de GoTrue à un motif ServeMux avec méthode (`PUT /auth/v1/user`)
  à côté de la garde : plus précis, il la contournerait. La garde reçoit la route, puis délègue.
- ❌ Ouvrir à GoTrue en direct une route qui reçoit un jeton : la garde fonctionne en liste
  d'admission (`@bearerRoutes` de Caddy), un jeton d'assistant n'y passerait plus.
- ❌ Annoncer ou demander le scope `openid` : GoTrue signe en HS256, brûle le code puis répond 500.
- ❌ Faire agir le worker au nom d'un membre sans `sub` dans les claims : deux déclencheurs
  prendraient l'appel pour le serveur.
- ❌ Lire l'adresse de la page dans `Uri.base` sur le web : `<base href="/">` la ramène à la racine
  (chemin et requête perdus) — `pageLocation()` lit `window.location`.
- ❌ Demander la ligne en retour d'un INSERT sur `calendars` (`.insert(...).select()`, donc
  `RETURNING`) : la règle de lecture `private.can_read_calendar(id)` relit la table, où la ligne
  tout juste insérée n'est pas encore visible — PostgREST répond 403 et rien n'est créé. Les faux
  dépôts des tests ne le voient pas : insérer, puis relire (`createCalendar`).
- ❌ Donner au widget d'accueil sa propre lecture du serveur avec la session de l'app, ou écrire
  sa copie sans vérifier que la lecture n'est pas dépassée : elle survivrait à la déconnexion.
