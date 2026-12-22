# Feuille de route d'Agora

Périmètre de la v1, par étapes livrables l'une après l'autre. Chaque étape se termine sur des
tests verts et une doc à jour ([`architecture.md`](./architecture.md)).

| # | Étape | Contenu | État |
|---|---|---|---|
| 0 | Fondations | Dépôt, squelettes app + worker, schéma et règle de visibilité (tests pgTAP) | ✅ |
| 1 | Comptes | ✅ e-mail + code à 6 chiffres (inscription, mot de passe oublié), profil (nom, langue app + e-mails, fuseau), suppression du compte (groupes transmis), « Continuer avec Google / Discord », liaison Discord a posteriori (profil) | ✅ |
| 2 | Agenda perso | ✅ vues jour/semaine/mois/planning (kalender), créer/modifier/supprimer, séries avec « cette occurrence / toute la série », masquage par rdv et par agenda, plusieurs agendas (couleur, affichage), glisser-déposer | ✅ |
| 3 | Groupes | ✅ créer, inviter (code + lien web), rejoindre avec le partage choisi, rôles (admins), transmettre, quitter, exclure ; vue superposée (couleur par membre), lien d'invitation ouvrant l'app Android (App Link) | ✅ |
| 4 | Worker : récurrences | ✅ pgx en rôle restreint, dépliage sur fenêtre glissante (1 an avant, 2 ans après), LISTEN/NOTIFY avec reconnexion, dépliage complet toutes les 6 h | ✅ |
| 5 | Import iCal | ✅ ajout d'un lien (aide Google/Outlook/Apple), relecture toutes les 30 min par le worker (ETag, bail, délai croissant), garde SSRF sur l'adresse résolue, état de synchro en temps réel, « Synchroniser maintenant », rdv importés en lecture seule (visibilité réglable) | ✅ |
| 6 | Rdv de groupe | ✅ proposer un rdv au groupe (tout membre ; créateur et admins modifient), fiche avec réponses présent / peut-être / absent (par occurrence pour une série), rdv de groupe dans l'agenda perso (ma réponse sur la tuile), agendas de groupe à montrer ou masquer | ✅ |
| 7 | Créneaux communs | ✅ « Trouver un créneau » : durée, période, heures, week-ends, membres requis ; `invisible` = libre (signalé), `busy` = pris, rdv du groupe = pris ; un rdv accepté (« présent ») dans un autre groupe rend occupé ; un appui propose le rdv | ✅ |
| 8 | Bot Discord | ✅ interactions signées, `/relier` et `/delier` (code d'admin créé dans l'app), `/agenda` (groupe du salon vu par le demandeur, ou agenda perso), `/dispo` (créneaux portés en Go), récap quotidien ou hebdomadaire et rappels des rdv du groupe (rdv perso plafonnés à « occupé »), liaison du compte Discord par OAuth depuis le profil, réglages dans l'app ([`discord-architecture.md`](./discord-architecture.md)) · en service, parcours vérifié sur Android (liaison du compte, du salon, commandes, rappel, récap) | ✅ |
| 9 | Mise en ligne | Supabase auto-hébergé + worker sur Hetzner (réglages `GOTRUE_*` et gabarits servis par URL), CAPTCHA sur les formulaires de compte, pages légales (dont : les rdv de groupe proposés survivent à la suppression du compte), fiche Play Store (lien web de suppression du compte : la version web) ✅ en ligne sur le Hetzner partagé : `agora.heianenterprise.com` (app web) et `api.agora.heianenterprise.com`, déploiement par `git push origin main:release`, répétition locale avant chaque changement ([`deployment.md`](./deployment.md)) · pages légales publiées (`/legal/`, bilingues : confidentialité, mentions, conditions) · vérification humaine (Turnstile) active sur inscription, connexion, renvoi de code et mot de passe oublié · reste avant d'ouvrir au public : fiche Play Store | en cours |
| 10 | Transports en commun | ✅ bouton « Y aller » sur la fiche d'un rdv qui a un lieu (`location`) : lien profond vers l'app d'itinéraire du téléphone, en transports, avec l'heure d'arrivée voulue ; départ = le domicile du compte (Moi → Trajets : adresse choisie parmi les suggestions de l'IGN, lisible de soi seul), ou la position actuelle, ou une adresse tapée pour ce calcul (non gardée) ; aucun calcul d'itinéraire, aucun sous-traitant. Cible France · livré : Citymapper (avec l'heure d'arrivée), Google Maps (sans : le lien ne la porte pas), autre app de cartes (Android) | ✅ |
| 11 | Assistants IA | ✅ serveur MCP dans le worker (OAuth 2.1 de GoTrue, inscription dynamique, consentement dans l'app web, assistants reconnus seulement) : sept outils au nom du membre — lire son agenda et ceux de ses groupes comme l'app les montre, créneaux communs, créer un rdv, le proposer au groupe, y répondre ; jamais modifier ni supprimer. Jeton d'assistant refusé partout ailleurs (PostgREST, temps réel, routes de compte), révocation immédiate depuis l'écran « Assistant IA » ; page publique `assistant.html` ([`mcp-architecture.md`](./mcp-architecture.md)) | ✅ |
| 12 | Temps de trajet | Durée du trajet depuis le domicile, en voiture et à pied, calculée par l'itinéraire de l'IGN (sans trafic, France seulement) : sur la fiche d'un rdv qui a un lieu, et en bande avant le rdv dans l'agenda ; mode préféré (automatique : à pied jusqu'à 15 min, sinon voiture) et choix par rdv (« pas de trajet » compris) ; **pour soi seul** — ni groupes, ni créneaux communs, ni Discord, ni assistant · livré : lieu retenu seulement si le texte nomme sa commune ou son code postal, point recalé hors de France écarté | ✅ |
| 13 | Lien de profil | ✅ « Partager mon profil » (Moi) : des liens nommés, chacun avec son niveau et ses agendas (« Travail » sans « Loisirs ») (détails ou occupé, plafonné par les réglages des agendas et des rdv), en lien ou QR code ; qui l'ouvre, connecté, se crée un proche garni d'une **copie figée** des rdv à venir (rouvrir le lien la rafraîchit, sans toucher à ce que la personne y a ajouté) ; supprimer un lien le ferme sans reprendre la copie ([`calendar-architecture.md`](./calendar-architecture.md) §Lien de profil) | ✅ |
| 14 | Widget d'accueil | Android : un widget redimensionnable (jour, sept jours, mois) qui montre l'agenda affiché dans l'app, depuis une copie locale qu'elle écrit ([`architecture.md`](./architecture.md) §7) | ✅ |

## Décisions de cadrage (2026-09-21)

- Public visé : **tout public**, Play Store. Android + web (Flutter) ; iOS plus tard.
- Synchro v1 : **lien iCal en lecture seule**. L'OAuth Google/Outlook et la synchro dans les deux
  sens sont hors v1.
- Vie privée : réglage **par groupe** + **par agenda** + **par rdv**, le plus restrictif
  l'emporte ; deux niveaux de masquage (`busy`, `invisible`).
- Discord : réponses visibles du seul demandeur ; récaps publics plafonnés à « occupé » pour les
  rdv perso.
- Langues : FR + EN dès le départ. `applicationId` : `app.agora`.
