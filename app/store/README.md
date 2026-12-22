# Fiche Play Store

Ce dossier contient ce qui part sur la fiche : les captures, l'icône, le
bandeau, et les textes. Tout y est **reproductible** — rien n'a été composé à
la main dans un éditeur d'images, et rien ne doit l'être : une capture se
refait à chaque libellé qui change, et une icône à chaque fois qu'on la
regarde sur un vrai téléphone.

## Ce qu'il y a ici

| Fichier | Produit par |
|---|---|
| [`declarations-play.md`](declarations-play.md) | les réponses aux questionnaires obligatoires, et ce qui les justifie |
| `01-agenda.png` … `08-mois.png` | captures d'émulateur, scène posée par [`tools/store/seed_demo.py`](../../tools/store/seed_demo.py) |
| `icon-512.png`, `feature-1024x500.png` | [`tools/store/make_store_assets.py`](../../tools/store/make_store_assets.py) |

Le même script écrit aussi les `mipmap-*` d'Android, l'icône adaptative et le
fond de l'écran de démarrage : l'icône de la fiche et celle du lanceur ne
peuvent donc pas diverger.

## Refaire les captures

Elles viennent d'un **émulateur**, pas du navigateur : Flutter web ignore le
ratio de pixels émulé et rend un layout de tablette, inutilisable pour une
fiche.

Huit captures, dans l'ordre de la fiche : `01-agenda` (vue Planning),
`02-groupe` (Coloc), `03-social` (onglet Social : anniversaire à venir, proche,
groupes), `04-creneaux` (Trouver un créneau), `05-rdv` (la Raclette et ses
réponses), `06-import` (Moi → Mes agendas → Importer un agenda, clavier fermé), `07-proche` (la page de Hugo),
`08-mois` (vue Mois : pastilles et liste du jour).

```bash
supabase db reset && python tools/store/seed_demo.py   # la scène de démo
# Les séries (anniversaire et horaires de Hugo) ne s'affichent que dépliées :
cd worker && AGORA_DATABASE_URL=postgresql://agora_worker:agora-worker-local@127.0.0.1:55322/postgres \
  AGORA_HTTP_ADDR=127.0.0.1:58091 go run ./cmd/worker &   # lancé AVANT la scène

# L'émulateur « agora », au format attendu par Play (9:16), à l'heure de Paris
# (sinon toute la scène glisse de deux heures), et une barre de statut propre
emulator -avd agora -no-snapshot-load -no-audio -gpu swiftshader_indirect &
adb shell cmd alarm set-timezone Europe/Paris
adb shell wm size 1080x1920 && adb shell wm density 420
adb shell settings put global sysui_demo_allowed 1
adb shell am broadcast -a com.android.systemui.demo -e command enter
adb shell am broadcast -a com.android.systemui.demo -e command clock -e hhmm 0930
adb shell am broadcast -a com.android.systemui.demo -e command battery -e level 100 -e plugged false
adb shell am broadcast -a com.android.systemui.demo -e command notifications -e visible false

# Le clavier virtuel décale le layout et fausse les appuis scriptés
adb shell settings put secure show_ime_with_hard_keyboard 0

cd app && flutter build apk --profile --target-platform android-x64 \
  --dart-define-from-file=config/emulateur.json     # SUPABASE_URL=http://10.0.2.2:55321
adb install -r -t build/app/outputs/flutter-apk/app-profile.apk
adb shell cmd locale set-app-locales app.agora --locales fr-FR
# Une capture : sur l'appareil, puis rapatriée (une redirection depuis Git
# Bash corrompt le PNG) ; Play veut du PNG 24 bits, sans couche alpha.
adb shell screencap -p /sdcard/c.png && adb pull /sdcard/c.png app/store/01-agenda.png
python -c "from PIL import Image; Image.open('app/store/01-agenda.png').convert('RGB').save('app/store/01-agenda.png')"
```

Pour les captures de l'agenda (01 et 08), Hugo est masqué (Agendas affichés) :
ses horaires de semaine couvriraient sinon la semaine de Camille.

Puis les envoyer sur la fiche, dans l'ordre de leur numéro, à la place des
précédentes (toutes les langues de fiche ; essai à blanc d'abord) :

```bash
python tools/store/publish_screenshots.py --dry-run
python tools/store/publish_screenshots.py
```

Trois pièges qui coûtent une heure chacun :

- **Le build `profile`, pas `debug`** : le bandeau « DEBUG » barre le coin de
  toute capture prise en debug.
- **Le trafic en clair** n'est rouvert que dans les variantes `debug` et
  `profile` du manifeste ; sans quoi un build de développement ne peut pas
  joindre la pile Supabase locale.
- **La langue** vient de `cmd locale set-app-locales`, pas des réglages de
  l'émulateur : c'est la préférence par application d'Android 13.

## Construire le binaire à envoyer

```bash
# config/prod.json est gitignoré : le recomposer depuis le coffre si besoin
# (SUPABASE_URL et AGORA_WEB_URL = API_URL et SITE_URL de ../.agora-secrets/
# supabase.env ; SUPABASE_PUBLISHABLE_KEY = ANON_KEY ; la clé de site
# Turnstile est dans turnstile.env).
cd app && flutter build appbundle --release --dart-define-from-file=config/prod.json

# Vérifier la signature AVANT d'envoyer, jamais après : un binaire signé avec
# la clé de débogage est accepté par Gradle sans un mot et refusé par Play une
# demi-heure plus tard, sans indice sur la cause.
"/c/Program Files/Android/Android Studio/jbr/bin/keytool.exe"   -printcert -jarfile build/app/outputs/bundle/release/app-release.aab
# Doit afficher : CN=Lelio Buton, OU=Agora, O=Heian Enterprise
# Ne doit jamais afficher : CN=Android Debug
```

Le fichier reste dans `app/build/app/outputs/bundle/release/` — les artefacts
de compilation ne remontent pas à la racine du conteneur.

## Les textes de la fiche

### Titre — validé

```
Agora — agendas partagés
```

24 caractères sur 30. « Agora » seul ne dit rien dans une recherche ; les deux
mots qui suivent portent la requête.

### Description courte — validée

```
Chacun partage ce qu'il veut, le groupe voit qui est pris et trouve un créneau.
```

78 caractères sur 80. Elle énonce la contrepartie (vous gardez la main) avant
le bénéfice (on trouve une date) — c'est l'ordre dans lequel l'app est
construite.

### Description longue — validée

1 743 caractères sur 4 000. **Chaque paragraphe tient sur une seule ligne** :
la console affiche le texte tel quel, et des retours à la ligne au milieu
d'une phrase donneraient un rendu haché sur téléphone. Les intertitres sont en
capitales et non en gras — ce champ n'accepte qu'un HTML très limité, des
astérisques s'y afficheraient tels quels.

```
Agora, c'est votre agenda — et celui de vos groupes.

Chacun a le sien : les rendez-vous que vous y notez, et ceux qui arrivent de Google Agenda, Outlook ou Apple par un simple lien iCal. Vous rejoignez ensuite un groupe — la coloc, la famille, l'équipe, le club — et c'est là que vous choisissez ce que vous montrez.

UN NIVEAU DE DÉTAIL PAR GROUPE

Pour chaque groupe, vous décidez : tous les détails, ou seulement « occupé » sans dire de quoi il s'agit. Le même jeudi soir peut être « Cours de dessin » pour vos colocataires et « occupé » pour le club de rando. Un rendez-vous précis, ou un agenda entier, peut aussi rester invisible.

VOIR QUI EST PRIS, SANS DEMANDER À PERSONNE

L'agenda du groupe superpose les semaines de ses membres, une couleur chacun. On y lit les creux, pas les secrets.

TROUVER LE CRÉNEAU QUI VA À TOUT LE MONDE

Dites la durée qu'il vous faut et la période à regarder : Agora liste les moments où personne n'est pris. Il n'y a plus qu'à en choisir un, et le rendez-vous est proposé au groupe.

PROPOSER, ET SAVOIR QUI VIENT

Un rendez-vous de groupe se répond en un appui : présent, peut-être, absent. Chacun voit où en sont les autres.

VOS AGENDAS EXTÉRIEURS, À JOUR TOUT SEULS

Collez le lien iCal de votre agenda Google, Outlook ou Apple, de votre emploi du temps ou de votre planning de travail : Agora le relit régulièrement. Ce lien n'est jamais affiché ni transmis à qui que ce soit.

CE QU'AGORA NE FAIT PAS

Pas de publicité, pas de revente de données, pas de profilage. Vos rendez-vous ne servent qu'à ce que vous en faites. Vous supprimez votre compte quand vous voulez, depuis l'application, et vos agendas partent avec.

Agora fonctionne aussi dans un navigateur : https://agora.heianenterprise.com
```

Trois absences volontaires : **le bot Discord** (il n'existe pas ; Google
sanctionne les descriptions qui promettent des fonctions absentes), **les
liens légaux** (Play a des champs dédiés) et **tout superlatif**. Seule
l'adresse web de l'app figure, parce qu'aucun champ ne la met en avant.

### Notes de version — 0.1.0+1

**500 caractères par langue.** Une *première* version n'a pas de nouveautés à
annoncer : ces notes décrivent ce que l'app fait, puisque c'est ce que les
testeurs liront en premier, et se terminent par une invitation à écrire — en
test fermé, un retour vaut mieux qu'une liste de correctifs.

Français (454) :

```
Première version de test d'Agora.

Vos agendas au même endroit : ceux que vous saisissez, ceux que vous importez par lien iCal, et ceux de vos groupes — avec, pour chaque groupe, le niveau de détail que vous choisissez. L'agenda du groupe montre qui est pris sans dire pourquoi, « Créneaux communs » trouve les moments libres de tout le monde, et un rendez-vous proposé se répond en un appui.

Vos retours sont les bienvenus : heianenterpriseyt@gmail.com
```

Anglais (405), si la fiche porte `en-US` :

```
First test release of Agora.

All your calendars in one place: the ones you type in, the ones you import from an iCal link, and your groups' — each group seeing only the level of detail you choose. The group calendar shows who is busy without saying why, "Common free times" finds the slots that suit everyone, and a proposed event is answered in one tap.

Feedback is welcome: heianenterpriseyt@gmail.com
```

### Notes de version — 0.2.0+3 (bot Discord)

Français (454), envoyées sur `alpha` :

```
Nouveau : le bot Discord d'Agora.

Reliez votre compte Discord (Profil → Discord), puis un salon à votre groupe (menu du groupe → Salon Discord). Dans Discord, /agenda montre votre agenda ou celui du groupe, /dispo trouve les créneaux libres de tout le monde. Le salon peut recevoir un récap quotidien ou hebdomadaire et des rappels avant les rdv du groupe ; vos rdv perso n'y apparaissent que comme « occupé ».

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.3.0+4 (« Y aller »)

Français (395), envoyées sur `alpha` :

```
Nouveau : « Y aller ».

Sur la fiche d'un rdv qui a un lieu, « Y aller » ouvre l'itinéraire en transports en commun : Citymapper (qui reçoit l'heure à laquelle arriver), Google Maps, ou une autre app de cartes. Départ depuis votre position, ou depuis une adresse que vous tapez pour l'occasion. Agora n'enregistre rien et ne demande pas votre position.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.4.0+5 (connexion Google et Discord)

Français (419), envoyées sur `alpha` :

```
Nouveau : se connecter avec Google ou Discord.

Sur les écrans de connexion et de création de compte, « Continuer avec Google » et « Continuer avec Discord » créent votre compte ou vous reconnectent, sans mot de passe. Si votre adresse est déjà inscrite sur Agora, vous retrouvez votre compte. Agora ne reçoit que votre nom et votre adresse e-mail, jamais votre agenda Google.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.4.1+6 (invitations ouvertes dans l'app)

Français (321), envoyées sur `alpha` :

```
Les liens d'invitation ouvrent maintenant l'app.

Quand quelqu'un vous envoie un lien pour rejoindre son groupe, il s'ouvre directement dans Agora au lieu du navigateur, sur l'écran « Rejoindre ». Si vous n'êtes pas connecté, l'invitation vous attend le temps de vous connecter.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.4.2+7 (semaine glissante, mise en conformité)

Français, envoyées sur `alpha` :

```
Sur téléphone, la vue Semaine montre maintenant trois jours à partir d'aujourd'hui et avance de trois en trois : la fin de semaine n'est plus cachée.

Le mois et le planning s'ouvrent sur le mois en cours, même le 1er.

À l'inscription, l'écran du code indique quoi faire si votre adresse a déjà un compte.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.4.3+8 (protection des comptes)

Français, envoyées sur `alpha` :

```
Agora protège mieux vos comptes : il n'est plus possible de deviner si une adresse e-mail est inscrite, ni par l'inscription, ni par « Mot de passe oublié », ni par la connexion. Ces actions prennent maintenant un court instant, toujours le même.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.5.0+9 (assistants IA)

Français, envoyées sur `alpha` :

```
Branchez votre assistant IA sur Agora : Claude, ChatGPT ou Cursor peut lire votre agenda et ceux de vos groupes comme l'app vous les montre, trouver un créneau commun, créer un rdv ou en proposer un au groupe — jamais rien modifier ni supprimer. Profil → Assistant IA donne l'adresse à brancher et la liste des accès, à retirer d'un geste. Le niveau de partage « Tout » le précise : l'assistant d'un membre voit aussi titres et lieux.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.6.0+10 (jumelage avec Arpente, barre d'agenda)

Français, envoyées sur `alpha` :

```
Jumelez un groupe Agora avec un groupe de visite Arpente, depuis le menu du groupe → Jumelage ou depuis Arpente. Chaque groupe propose alors « Rejoindre aussi » dans l'autre app ; chacun rejoint lui-même et choisit ce qu'il partage.

Barre d'agenda revue : navigation centrée, nom de la période affichée, et sur téléphone les vues passent sous la navigation.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.7.0+11 (agendas de proches)

Français, envoyées sur `alpha` :

```
Tenez l'agenda de vos proches : Mes agendas → Ajouter un proche. Notez-y ses jours de repos et son anniversaire (répété tous les ans), ou importez son planning par lien iCal. Ces agendas restent à vous seul : jamais vus de vos groupes, jamais comptés comme vos créneaux pris.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.8.0+12 (refonte de l'interface)

Français, envoyées sur `alpha` :

```
Nouvelle navigation : Agenda, Social, Moi. Social réunit proches et groupes, avec les anniversaires à venir ; la page d'un proche note en un geste son anniversaire, ses horaires ou un repos. Répétitions : jours au choix, une semaine sur deux, date de fin. L'agenda gagne de la place sur téléphone, et un rdv s'ouvre d'abord en lecture. Dans un groupe, « Je partage » se voit en tête et l'invitation se partage par SMS ou WhatsApp.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.8.1+13 (vue Mois corrigée)

Français, envoyées sur `alpha` :

```
Vue Mois sur téléphone : les rendez-vous d'un même jour s'affichent tous en pastilles, au lieu d'un « +1 » dès le deuxième.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.8.2+14 (tutoiement partout)

Français, envoyées sur `alpha` :

```
L'application vous tutoie désormais partout : les quelques écrans qui vous vouvoyaient encore sont harmonisés.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.9.0+15 (proches reliés, formulaires courts, Google)

Français, envoyées sur `alpha` :

```
Proches : un anniversaire ne demande plus qu'une date, et des horaires de travail que les jours et les heures ; les repos s'en déduisent. « Congé » note un jour ou une période. Reliez un proche à un membre de vos groupes : son nom suit son profil, et sa page montre ce qu'il partage dans vos groupes. Moi → Connexions relie aussi votre compte Google.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.10.0+16 (rdv venu d'Arpente, jumelage avec DewDrop)

Français, envoyées sur `alpha` :

```
Un parcours préparé dans Arpente s'ouvre dans Agora : vérifiez le rendez-vous, puis rangez-le dans votre agenda ou proposez-le au groupe jumeau.

Un groupe se jumelle aussi avec un cercle DewDrop : ses membres y demandent à entrer.

Corrigé : proposer un rendez-vous au groupe ne perd plus votre saisie quand un agenda change ailleurs.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.11.0+17 (domicile et temps de trajet)

Français, envoyées sur `alpha` :

```
Posez votre domicile (Moi → Trajets) : « Y aller » en part, et la fiche d'un rendez-vous qui a un lieu donne le temps de trajet en voiture et à pied, avec l'heure à laquelle partir.

Dans l'agenda, une bande avant chaque rendez-vous montre le trajet. Choisissez le mode pour un rendez-vous, ou « Pas de trajet ». Calcul de l'IGN, sans trafic, visible de vous seul.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.12.0+18 (rdv semblables)

Français, envoyées sur `alpha` :

```
Un cours noté séance par séance se modifie d'un coup : changez par exemple le lieu d'une séance, puis cochez « Appliquer aussi aux … suivants ». Les séances de même titre, au même jour et à la même heure, reçoivent ce que vous avez changé ; chacune garde sa date, son heure et sa description.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.13.0+19 (lien de profil)

Français, envoyées sur `alpha` :

```
Partagez votre profil : Moi → Partager mon profil. Créez un lien (ou un QR code) par personne, avec le niveau de détail de votre choix, « Tout » ou « Occupé ». Qui l'ouvre se crée un proche avec une copie de vos rendez-vous à venir, plafonnée par ce que vous avez caché. La copie ne se met pas à jour : rouvrir le lien la rafraîchit. Supprimer le lien le ferme.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.13.1+20 (trajet)

Français, envoyées sur `alpha` :

```
Trajet : quand deux rendez-vous se suivent le même jour à la même adresse, le second n'affiche plus de temps de trajet, puisque vous y êtes déjà.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.14.0+21 (agendas d'un lien de profil)

Français, envoyées sur `alpha` :

```
Partager son profil : vous choisissez maintenant quels agendas chaque lien (ou QR code) partage. Par exemple le travail, sans les loisirs. Tous vos agendas sont cochés au départ ; un agenda ajouté plus tard n'est pas partagé tout seul. Vos liens existants continuent de tout partager.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.14.1+22 (agenda qui garde sa page)

Français, envoyées sur `alpha` :

```
Agenda : en parcourant les semaines ou les mois, l'agenda ne vous ramène plus sur aujourd'hui quand il se recharge. Vous restez sur la page où vous étiez.

Vos retours : heianenterpriseyt@gmail.com
```

### Notes de version — 0.15.0+23 (widget d'écran d'accueil)

Français, envoyées sur `alpha` :

```
Nouveau : un widget pour votre écran d'accueil. Selon sa taille, il montre la journée, la semaine ou le mois de votre agenda. Ajoutez-le depuis les widgets de votre téléphone, puis ouvrez Agora une fois. Il se met à jour quand vous ouvrez l'application.

Vos retours : heianenterpriseyt@gmail.com
```

**Aux versions suivantes, le ton change** : on n'y met que ce qui a bougé
depuis la précédente. Et il faut incrémenter `version:` dans
`app/pubspec.yaml` — Play refuse deux bundles portant le même `versionCode`.
