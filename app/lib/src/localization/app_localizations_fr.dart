// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Agora';

  @override
  String get homeTagline => 'Tes agendas, ensemble.';

  @override
  String homeGreeting(String name) {
    return 'Bonjour, $name !';
  }

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordHelper =>
      '8 caractères minimum, avec des lettres et des chiffres.';

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get displayNameHelper => 'Visible par les membres de tes groupes.';

  @override
  String get codeLabel => 'Code à 6 chiffres';

  @override
  String get signInTitle => 'Connexion';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get forgotPasswordLink => 'Mot de passe oublié ?';

  @override
  String get noAccountPrompt => 'Pas encore de compte ?';

  @override
  String get createAccountLink => 'Créer un compte';

  @override
  String get confirmEmailAction => 'Recevoir un code de confirmation';

  @override
  String get signUpTitle => 'Créer un compte';

  @override
  String get signUpButton => 'Créer mon compte';

  @override
  String get haveAccountPrompt => 'Déjà un compte ?';

  @override
  String get signInLink => 'Se connecter';

  @override
  String get verifyEmailTitle => 'Vérifie ton adresse';

  @override
  String verifyEmailInstructions(String email) {
    return 'Saisis le code à 6 chiffres envoyé à $email.';
  }

  @override
  String get verifyEmailExistingAccountHint =>
      'Cette adresse a déjà un compte ? Aucun code n’arrivera : connecte-toi, ou passe par « Mot de passe oublié ».';

  @override
  String get verifyButton => 'Valider';

  @override
  String get resendCodeButton => 'Renvoyer le code';

  @override
  String get codeResent => 'Nouveau code envoyé.';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié';

  @override
  String get forgotPasswordInstructions =>
      'Indique ton adresse : si un compte y est associé, tu recevras un code pour choisir un nouveau mot de passe.';

  @override
  String get sendCodeButton => 'Recevoir un code';

  @override
  String get resetPasswordTitle => 'Nouveau mot de passe';

  @override
  String resetPasswordInstructions(String email) {
    return 'Saisis le code reçu à $email et choisis un nouveau mot de passe.';
  }

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get resetPasswordButton => 'Changer le mot de passe';

  @override
  String get profileLanguageLabel => 'Langue';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get profileTimezoneLabel => 'Fuseau horaire';

  @override
  String get useDeviceTimezone => 'Utiliser celui de cet appareil';

  @override
  String get saveButton => 'Enregistrer';

  @override
  String get profileSaved => 'Profil enregistré.';

  @override
  String get errorCaptchaFailed =>
      'La vérification a échoué. Réessaie dans un instant.';

  @override
  String get deleteAccountLeftBehind =>
      'Ces rdv que tu as proposés resteront à leurs groupes, sans auteur, mais avec leur texte :';

  @override
  String deleteAccountLeftBehindItem(String title, String group) {
    return '$title — $group';
  }

  @override
  String deleteAccountLeftBehindMore(int count) {
    return 'et $count autres';
  }

  @override
  String get deleteAccountAlsoEvents => 'Supprimer aussi ces rdv';

  @override
  String get legalSectionTitle => 'Informations légales';

  @override
  String get legalPrivacy => 'Politique de confidentialité';

  @override
  String get legalNotice => 'Mentions légales';

  @override
  String get legalTerms => 'Conditions d\'utilisation';

  @override
  String get legalLinkFailed => 'Impossible d\'ouvrir cette page.';

  @override
  String get signOutButton => 'Se déconnecter';

  @override
  String get validationEmail => 'Adresse e-mail invalide.';

  @override
  String get validationPasswordTooShort => '8 caractères minimum.';

  @override
  String get validationPasswordLettersDigits =>
      'Il faut des lettres et des chiffres.';

  @override
  String get validationCode => 'Le code fait 6 chiffres.';

  @override
  String get validationDisplayName => 'Entre 1 et 60 caractères.';

  @override
  String get errorInvalidCredentials => 'Adresse ou mot de passe incorrect.';

  @override
  String get errorEmailNotConfirmed =>
      'Confirme d\'abord ton adresse avec le code reçu par e-mail.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Un compte existe déjà avec cette adresse. Connecte-toi, ou passe par « Mot de passe oublié ».';

  @override
  String get errorInvalidCode => 'Code incorrect ou expiré.';

  @override
  String get errorWeakPassword =>
      'Mot de passe trop faible : 8 caractères minimum, avec des lettres et des chiffres.';

  @override
  String get errorInvalidEmail => 'Adresse e-mail invalide.';

  @override
  String get errorRateLimited =>
      'Trop de tentatives. Réessaie dans quelques minutes.';

  @override
  String get errorInvalidTimezone => 'Fuseau horaire inconnu.';

  @override
  String get errorNetwork =>
      'Impossible de joindre le serveur. Vérifie ta connexion.';

  @override
  String get errorUnknown => 'Une erreur est survenue. Réessaie.';

  @override
  String get deleteAccountButton => 'Supprimer mon compte';

  @override
  String get deleteAccountTitle => 'Supprimer ton compte ?';

  @override
  String get deleteAccountBody =>
      'Ton profil, tes agendas et tes rendez-vous seront effacés définitivement. Les groupes dont tu es propriétaire passent à un autre membre ; ceux où tu es seul·e sont supprimés. Cette action est irréversible.';

  @override
  String get deleteAccountConfirm => 'Supprimer définitivement';

  @override
  String get cancelButton => 'Annuler';

  @override
  String get accountDeleted => 'Ton compte a été supprimé.';

  @override
  String get agendaTitle => 'Agenda';

  @override
  String get viewDay => 'Jour';

  @override
  String get viewWeek => 'Semaine';

  @override
  String get viewMonth => 'Mois';

  @override
  String get viewSchedule => 'Planning';

  @override
  String get todayButton => 'Aujourd\'hui';

  @override
  String get previousPeriod => 'Période précédente';

  @override
  String get nextPeriod => 'Période suivante';

  @override
  String agendaPeriodSameMonth(
    String first,
    String last,
    String month,
    String year,
  ) {
    return '$first – $last $month $year';
  }

  @override
  String agendaPeriodSameYear(String first, String last, String year) {
    return '$first – $last $year';
  }

  @override
  String get newEventTooltip => 'Nouveau rendez-vous';

  @override
  String get newEventTitle => 'Nouveau rendez-vous';

  @override
  String get editEventTitle => 'Modifier le rendez-vous';

  @override
  String get eventTitleLabel => 'Titre';

  @override
  String get eventLocationLabel => 'Lieu';

  @override
  String get eventDescriptionLabel => 'Notes';

  @override
  String get allDayLabel => 'Journée entière';

  @override
  String get startsLabel => 'Début';

  @override
  String get endsLabel => 'Fin';

  @override
  String get repeatLabel => 'Répétition';

  @override
  String get repeatNever => 'Jamais';

  @override
  String get repeatDaily => 'Tous les jours';

  @override
  String get repeatWeekly => 'Toutes les semaines';

  @override
  String get repeatMonthly => 'Tous les mois';

  @override
  String get repeatYearly => 'Tous les ans';

  @override
  String get repeatAdvanced => 'Règle avancée (importée)';

  @override
  String get visibilityLabel => 'Pour les membres de mes groupes';

  @override
  String get visibilityInherit => 'Selon le groupe';

  @override
  String get visibilityBusy => 'Occupé, sans détail';

  @override
  String get visibilityInvisible => 'Invisible';

  @override
  String get deleteEventButton => 'Supprimer';

  @override
  String get validationTitle => 'Entre 1 et 200 caractères.';

  @override
  String get validationEndBeforeStart => 'La fin doit être après le début.';

  @override
  String get eventSaved => 'Rendez-vous enregistré.';

  @override
  String get eventDeleted => 'Rendez-vous supprimé.';

  @override
  String get scopeTitle => 'Rendez-vous répété';

  @override
  String get scopeEditBody =>
      'Modifier seulement cette occurrence, ou toute la série ?';

  @override
  String get scopeDeleteBody =>
      'Supprimer seulement cette occurrence, ou toute la série ?';

  @override
  String get scopeThisOccurrence => 'Cette occurrence';

  @override
  String get scopeWholeSeries => 'Toute la série';

  @override
  String get noEventsInRange => 'Aucun rendez-vous sur cette période.';

  @override
  String get errorEventNotFound => 'Ce rendez-vous n\'existe plus.';

  @override
  String get errorLastCalendar =>
      'Garde au moins un agenda : c\'est là que se rangent tes nouveaux rendez-vous.';

  @override
  String get errorCalendarNotFound => 'Cet agenda n\'existe plus.';

  @override
  String get calendarsTitle => 'Mes agendas';

  @override
  String get newCalendarButton => 'Nouvel agenda';

  @override
  String get newCalendarTitle => 'Nouvel agenda';

  @override
  String get editCalendarTitle => 'Modifier l\'agenda';

  @override
  String get calendarNameLabel => 'Nom';

  @override
  String get calendarColorLabel => 'Couleur';

  @override
  String calendarVisibilitySummary(String level) {
    return 'Groupes : $level';
  }

  @override
  String get validationCalendarName => 'Entre 1 et 60 caractères.';

  @override
  String get calendarSaved => 'Agenda enregistré.';

  @override
  String get deleteCalendarButton => 'Supprimer l\'agenda';

  @override
  String deleteCalendarTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String deleteCalendarBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ses $count rendez-vous seront supprimés avec lui, définitivement.',
      one: 'Son rendez-vous sera supprimé avec lui, définitivement.',
      zero: 'Il ne contient aucun rendez-vous.',
    );
    return '$_temp0';
  }

  @override
  String get calendarDeleted => 'Agenda supprimé.';

  @override
  String get lastCalendarHint => 'Ton seul agenda ne peut pas être supprimé.';

  @override
  String get eventCalendarLabel => 'Agenda';

  @override
  String get scopeMoveBody =>
      'Déplacer seulement cette occurrence, ou toute la série ?';

  @override
  String get scopeCalendarMoveNote =>
      'Changer d\'agenda s\'applique toujours à toute la série.';

  @override
  String similarEventsApply(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Appliquer aussi aux $count « $title » suivants',
      one: 'Appliquer aussi au « $title » suivant',
    );
    return '$_temp0';
  }

  @override
  String similarEventsSlot(String weekday, String time) {
    return 'Chaque $weekday à $time';
  }

  @override
  String similarEventsSlotAllDay(String weekday) {
    return 'Chaque $weekday';
  }

  @override
  String similarEventsCopies(String slot, String fields) {
    return '$slot · recopie : $fields';
  }

  @override
  String similarEventsCopiesNothing(String slot) {
    return '$slot · recopie ce que tu changes, sauf la date et l\'heure';
  }

  @override
  String get similarFieldTitle => 'titre';

  @override
  String get similarFieldLocation => 'lieu';

  @override
  String get similarFieldDescription => 'description';

  @override
  String get similarFieldVisibility => 'visibilité';

  @override
  String get similarFieldCalendar => 'agenda';

  @override
  String get eventMoved => 'Rendez-vous déplacé.';

  @override
  String get errorInvalidInvite =>
      'Ce code d\'invitation n\'est pas valable : inconnu, expiré ou déjà utilisé.';

  @override
  String get errorNotGroupMember => 'Tu ne fais pas partie de ce groupe.';

  @override
  String get errorNotGroupOwner =>
      'Seul le propriétaire du groupe peut faire cela.';

  @override
  String get errorInvalidMember =>
      'Cette personne ne fait pas partie du groupe.';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get groupsTitle => 'Groupes';

  @override
  String get noGroups =>
      'Aucun groupe pour l\'instant. Crées-en un, ou rejoins celui d\'un proche avec son code.';

  @override
  String get newGroupButton => 'Nouveau groupe';

  @override
  String get joinWithCodeButton => 'Rejoindre avec un code';

  @override
  String get groupRoleOwner => 'Propriétaire';

  @override
  String get groupRoleAdmin => 'Admin';

  @override
  String get groupRoleMember => 'Membre';

  @override
  String groupMyShare(String level) {
    return 'Tu partages : $level';
  }

  @override
  String get newGroupTitle => 'Nouveau groupe';

  @override
  String get groupNameLabel => 'Nom du groupe';

  @override
  String get groupDescriptionLabel => 'Description (facultative)';

  @override
  String get validationGroupName => 'Entre 1 et 60 caractères.';

  @override
  String get createButton => 'Créer';

  @override
  String get groupCreated => 'Groupe créé.';

  @override
  String get joinTitle => 'Rejoindre un groupe';

  @override
  String get inviteCodeLabel => 'Code d\'invitation';

  @override
  String get continueButton => 'Continuer';

  @override
  String joinGroupQuestion(String name) {
    return 'Rejoindre « $name » ?';
  }

  @override
  String joinMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get joinShareQuestion =>
      'Que verront les autres membres de ton agenda ?';

  @override
  String get shareDetails => 'Tout : titres et lieux';

  @override
  String get shareBusy => 'Occupé, sans détail';

  @override
  String get shareNothing => 'Rien';

  @override
  String get shareHint =>
      'Tu pourras changer ce choix à tout moment dans le groupe. Tes agendas et rendez-vous masqués restent masqués.';

  @override
  String get joinButton => 'Rejoindre';

  @override
  String get alreadyMember => 'Tu fais déjà partie de ce groupe.';

  @override
  String get openGroupButton => 'Ouvrir le groupe';

  @override
  String joinedGroup(String name) {
    return 'Bienvenue dans « $name » !';
  }

  @override
  String get groupMembersTooltip => 'Membres';

  @override
  String get inviteTooltip => 'Inviter';

  @override
  String get memberYou => 'Toi';

  @override
  String get busyLabel => 'Occupé';

  @override
  String get groupEventOwner => 'Groupe';

  @override
  String get renameGroup => 'Renommer le groupe';

  @override
  String get groupSaved => 'Groupe enregistré.';

  @override
  String get leaveGroup => 'Quitter le groupe';

  @override
  String leaveGroupTitle(String name) {
    return 'Quitter « $name » ?';
  }

  @override
  String get leaveGroupBody =>
      'Tu ne verras plus l\'agenda du groupe, et le groupe ne verra plus le tien.';

  @override
  String get leftGroup => 'Tu as quitté le groupe.';

  @override
  String get ownerMustTransfer =>
      'Transmets d\'abord le groupe à un autre membre pour pouvoir le quitter.';

  @override
  String get deleteGroup => 'Supprimer le groupe';

  @override
  String deleteGroupTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deleteGroupBody =>
      'Le groupe disparaît pour tous ses membres. Leurs agendas personnels ne sont pas touchés.';

  @override
  String get groupDeleted => 'Groupe supprimé.';

  @override
  String get membersTitle => 'Membres';

  @override
  String get myShareLabel => 'Ce que je partage avec ce groupe';

  @override
  String memberShares(String level) {
    return 'Partage : $level';
  }

  @override
  String get makeAdmin => 'Nommer admin';

  @override
  String get removeAdmin => 'Retirer le rôle d\'admin';

  @override
  String get transferGroup => 'Transmettre le groupe';

  @override
  String transferTitle(String name) {
    return 'Transmettre le groupe à $name ?';
  }

  @override
  String transferBody(String name) {
    return '$name en deviendra propriétaire ; tu resteras admin.';
  }

  @override
  String get removeMember => 'Exclure du groupe';

  @override
  String removeMemberTitle(String name) {
    return 'Exclure $name ?';
  }

  @override
  String get memberRemoved => 'Membre exclu.';

  @override
  String get roleChanged => 'Rôle mis à jour.';

  @override
  String get groupTransferred => 'Groupe transmis.';

  @override
  String get shareSaved => 'Partage enregistré.';

  @override
  String inviteTitle(String name) {
    return 'Inviter dans « $name »';
  }

  @override
  String inviteCodeHint(String date) {
    return 'Toute personne qui a ce code peut rejoindre le groupe jusqu\'au $date.';
  }

  @override
  String get copyCode => 'Copier le code';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get codeCopied => 'Code copié.';

  @override
  String get linkCopied => 'Lien copié.';

  @override
  String get revokeInvite => 'Désactiver ce code';

  @override
  String get inviteRevoked => 'Code désactivé.';

  @override
  String get errorInvalidFeedUrl =>
      'Ce lien n\'est pas un lien d\'agenda valable : il doit commencer par https:// ou webcal://.';

  @override
  String get errorTooManyFeeds =>
      'Tu as déjà importé 10 agendas : supprimes-en un pour en ajouter un autre.';

  @override
  String get importCalendarTitle => 'Importer un agenda';

  @override
  String get importCalendarHint => 'Google, Outlook, Apple… par son lien iCal';

  @override
  String get importCalendarButton => 'Importer';

  @override
  String get importUrlLabel => 'Lien iCal de l\'agenda';

  @override
  String get importUrlPrivacy =>
      'Ce lien ouvre tout ton agenda : il reste sur le serveur d\'Agora, qui ne le montre à personne, pas même à tes groupes.';

  @override
  String get validationFeedUrl =>
      'Colle un lien qui commence par https:// ou webcal://, sans espace.';

  @override
  String get importHelpTitle => 'Où trouver ce lien ?';

  @override
  String get importHelpGoogle =>
      'Sur ordinateur : Paramètres → ton agenda → Intégrer l\'agenda → « Adresse secrète au format iCal ».';

  @override
  String get importHelpOutlook =>
      'Paramètres → Calendrier → Calendriers partagés → Publier un calendrier → choisis l\'agenda, puis copie le lien ICS.';

  @override
  String get importHelpApple =>
      'App Calendrier → partager l\'agenda → coche « Calendrier public » → copie le lien webcal://.';

  @override
  String get importHelpRefresh =>
      'Agora relit l\'agenda toutes les 30 minutes. Ses rendez-vous sont en lecture seule : on les modifie dans l\'agenda d\'origine.';

  @override
  String get calendarImported =>
      'Agenda importé : ses rendez-vous arrivent dans un instant.';

  @override
  String get importedCalendarLabel => 'Importé par lien iCal';

  @override
  String get syncNowButton => 'Synchroniser maintenant';

  @override
  String get syncRequested => 'Synchronisation demandée.';

  @override
  String get syncPending => 'Première synchronisation en cours…';

  @override
  String syncedAt(String when) {
    return 'Synchronisé le $when';
  }

  @override
  String get syncErrorUnreachable =>
      'Lien injoignable pour l\'instant ; nouvel essai bientôt.';

  @override
  String get syncErrorTimeout =>
      'Le serveur de l\'agenda ne répond pas ; nouvel essai bientôt.';

  @override
  String get syncErrorNotFound =>
      'Lien introuvable : l\'agenda a été supprimé ou son lien a changé.';

  @override
  String get syncErrorForbidden =>
      'Accès refusé : ce lien n\'est plus valable.';

  @override
  String get syncErrorHttp =>
      'Le serveur de l\'agenda a répondu par une erreur ; nouvel essai bientôt.';

  @override
  String get syncErrorTooLarge => 'Agenda trop volumineux (plus de 5 Mo).';

  @override
  String get syncErrorNotCalendar => 'Ce lien ne mène pas à un agenda iCal.';

  @override
  String get syncErrorBlockedAddress =>
      'Ce lien mène à une adresse privée, refusée par Agora.';

  @override
  String get syncErrorTooManyEvents =>
      'Agenda trop chargé : plus de 5 000 rendez-vous à importer.';

  @override
  String get syncErrorUnknown => 'La dernière synchronisation a échoué.';

  @override
  String get importedEventReadOnly =>
      'Rendez-vous importé : modifie-le dans l\'agenda d\'origine. Tu choisis ici ce qu\'en voient tes groupes.';

  @override
  String get importedEventSeriesNote => 'S\'applique à toute la série.';

  @override
  String get eventVisibilitySaved => 'Réglage enregistré.';

  @override
  String get proposeEventButton => 'Proposer un rdv';

  @override
  String get eventProposed => 'Rendez-vous proposé au groupe.';

  @override
  String get myResponseLabel => 'Ma réponse';

  @override
  String get responseYes => 'Présent';

  @override
  String get responseMaybe => 'Peut-être';

  @override
  String get responseNo => 'Absent';

  @override
  String get responseNone => 'Sans réponse';

  @override
  String get responsesTitle => 'Réponses';

  @override
  String responseSectionTitle(String label, int count) {
    return '$label · $count';
  }

  @override
  String proposedBy(String name) {
    return 'Proposé par $name';
  }

  @override
  String get responseSaved => 'Réponse enregistrée.';

  @override
  String get responseRemoved => 'Réponse retirée.';

  @override
  String get occurrenceResponseNote =>
      'Rendez-vous répété : ta réponse vaut pour cette date.';

  @override
  String get proposedByMe => 'Proposé par toi';

  @override
  String get findSlotTooltip => 'Trouver un créneau';

  @override
  String get findSlotTitle => 'Créneaux communs';

  @override
  String get slotDurationLabel => 'Durée';

  @override
  String get slotPeriodLabel => 'Période';

  @override
  String slotPeriodDays(int count) {
    return '$count prochains jours';
  }

  @override
  String get slotNotBeforeLabel => 'Pas avant';

  @override
  String get slotNotAfterLabel => 'Pas après';

  @override
  String get slotWeekendsLabel => 'Week-ends compris';

  @override
  String get slotAllDayLabel => 'Les journées entières comptent comme prises';

  @override
  String get slotMembersLabel => 'Qui doit être là';

  @override
  String slotInvisibleNote(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$names ne partagent pas leur agenda avec le groupe : ces personnes paraissent toujours libres.',
      one:
          '$names ne partage pas son agenda avec le groupe : cette personne paraît toujours libre.',
    );
    return '$_temp0';
  }

  @override
  String get slotsHint =>
      'Seul ce que chacun partage avec le groupe compte ; un rdv du groupe prend le créneau.';

  @override
  String get slotsNone =>
      'Aucun créneau libre pour tout le monde sur cette période.';

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes';
  }

  @override
  String get slotMoreCriteria => 'Heures, jours et membres';

  @override
  String get errorNotGroupAdmin => 'Seul un admin du groupe peut faire cela.';

  @override
  String get errorDiscordAlreadyLinked =>
      'Ce compte Discord est déjà relié à un autre compte Agora.';

  @override
  String get discordSectionTitle => 'Discord';

  @override
  String discordAccountLinked(String name) {
    return 'Relié à $name';
  }

  @override
  String get discordAccountNotLinked =>
      'Relie ton compte Discord pour utiliser /agenda et /dispo avec le bot Agora.';

  @override
  String get discordLinkButton => 'Relier Discord';

  @override
  String get discordUnlinkButton => 'Délier';

  @override
  String get discordLinkFailed => 'Impossible d\'ouvrir Discord.';

  @override
  String get googleSectionTitle => 'Google';

  @override
  String googleAccountLinked(String account) {
    return 'Relié à $account';
  }

  @override
  String googleAccountOnlyWayIn(String account) {
    return 'Tu te connectes avec $account.';
  }

  @override
  String get googleAccountNotLinked =>
      'Relie ton compte Google pour te connecter en un geste.';

  @override
  String get googleLinkButton => 'Relier Google';

  @override
  String get googleUnlinkButton => 'Délier';

  @override
  String get googleLinkFailed => 'Impossible d\'ouvrir Google.';

  @override
  String get errorGoogleAlreadyLinked =>
      'Ce compte Google est déjà relié à un autre compte Agora.';

  @override
  String get errorLastSignInMethod =>
      'C\'est ton seul moyen de te connecter : il ne peut pas être délié.';

  @override
  String get groupDiscordMenu => 'Salon Discord';

  @override
  String get discordChannelTitle => 'Salon Discord';

  @override
  String get discordChannelNone =>
      'Aucun salon Discord n\'est relié à ce groupe.';

  @override
  String get discordChannelAskAdmin => 'Un admin du groupe peut en relier un.';

  @override
  String discordChannelLinked(String name) {
    return 'Relié à #$name';
  }

  @override
  String get discordChannelLinkedUnnamed => 'Relié à un salon Discord';

  @override
  String get discordLinkSteps =>
      'Invite le bot sur ton serveur, puis crée un code et tape la commande dans le salon voulu. Il faut pouvoir gérer ce salon.';

  @override
  String get discordInviteBot => 'Inviter le bot sur un serveur';

  @override
  String get discordCreateCode => 'Créer un code de liaison';

  @override
  String get discordCodeInstructions =>
      'Dans les 10 minutes, tape dans le salon à relier :';

  @override
  String discordLinkCommand(String code) {
    return '/relier $code';
  }

  @override
  String get discordCopyCommand => 'Copier';

  @override
  String get discordCommandCopied => 'Commande copiée.';

  @override
  String get discordCheckLink => 'J\'ai tapé la commande';

  @override
  String get discordRecapLabel => 'Récap dans le salon';

  @override
  String get discordRecapOff => 'Aucun';

  @override
  String get discordRecapDaily => 'Chaque jour';

  @override
  String get discordRecapWeekly => 'Chaque semaine';

  @override
  String get discordRecapDay => 'Jour';

  @override
  String get discordRecapHour => 'Heure';

  @override
  String discordRecapHourValue(int hour) {
    return '$hour h';
  }

  @override
  String discordRecapTimezone(String timezone) {
    return 'Heures de $timezone';
  }

  @override
  String get discordReminderLabel => 'Rappel avant les rdv du groupe';

  @override
  String get discordReminderOff => 'Aucun';

  @override
  String get discordReminder15 => '15 min avant';

  @override
  String get discordReminder60 => '1 h avant';

  @override
  String get discordReminder1440 => 'La veille';

  @override
  String get discordPublicNotice =>
      'Tout le salon voit les récaps et les rappels, même des personnes hors du groupe : les rdv du groupe y figurent en détail, les rdv personnels seulement comme « occupé ».';

  @override
  String get discordSaved => 'Réglages enregistrés.';

  @override
  String get discordUnlinkChannel => 'Délier le salon';

  @override
  String get goThereButton => 'Y aller';

  @override
  String get goThereTitle => 'Y aller en transports';

  @override
  String goThereArriveBy(String when) {
    return 'Pour arriver le $when';
  }

  @override
  String get goThereOriginLabel => 'Départ';

  @override
  String get goThereOriginHelper =>
      'Vide : depuis ta position. Une adresse tapée ici n\'est pas enregistrée.';

  @override
  String get goThereFromMyPosition => 'Depuis ma position';

  @override
  String get goThereCitymapper => 'Citymapper';

  @override
  String get goThereGoogleMaps => 'Google Maps';

  @override
  String get goThereGoogleNote =>
      'Dans Google Maps, règle l\'heure d\'arrivée toi-même : le lien ne peut pas la transmettre.';

  @override
  String get goThereOtherApp => 'Autre app de cartes';

  @override
  String get goThereFailed => 'Aucune app n\'a pu ouvrir l\'itinéraire.';

  @override
  String get travelTitle => 'Trajets';

  @override
  String get travelTileNoHome => 'Aucun domicile';

  @override
  String get travelHomeTitle => 'Domicile';

  @override
  String get travelNoHome =>
      'Aucun domicile enregistré : « Y aller » part de ta position.';

  @override
  String get travelClearHome => 'Effacer mon domicile';

  @override
  String get travelHomeSearchLabel => 'Chercher une adresse';

  @override
  String get travelHomeSearchHelper =>
      'Une adresse en France, à choisir dans les suggestions.';

  @override
  String get travelNoAddressFound =>
      'Aucune adresse trouvée. Essaie avec le numéro, la rue et la ville.';

  @override
  String get travelHomeSaved => 'Domicile enregistré.';

  @override
  String get travelHomeCleared => 'Domicile effacé.';

  @override
  String get travelHomePrivacy =>
      'Toi seul vois ton domicile et tes trajets : ni tes groupes, ni Discord, ni un assistant IA. Pour calculer un trajet, l\'app envoie à l\'IGN le lieu du rdv, jamais son titre, et ton domicile arrondi à une centaine de mètres. Adresses et itinéraires : Géoplateforme de l\'IGN.';

  @override
  String get travelTimesTitle => 'Temps de trajet';

  @override
  String get travelModeAuto => 'Auto';

  @override
  String get travelModeCar => 'Voiture';

  @override
  String get travelModeWalk => 'À pied';

  @override
  String get travelModeAutoHelper =>
      'Auto : à pied jusqu\'à un quart d\'heure de marche, sinon en voiture. Les durées de l\'IGN ignorent le trafic : une estimation.';

  @override
  String get travelShowInAgenda => 'Trajets dans l\'agenda';

  @override
  String get travelShowInAgendaHelper =>
      'Une bande avant chaque rdv qui a un lieu, en vue jour, semaine et planning.';

  @override
  String get travelSetHomeHint =>
      'Pose ton domicile pour voir le temps de trajet';

  @override
  String get travelComputing => 'Calcul du trajet…';

  @override
  String get travelPlaceUnknown =>
      'Lieu non reconnu pour le trajet : ajoute la ville au lieu du rdv.';

  @override
  String get travelNoRoute => 'pas de chemin';

  @override
  String get travelUnavailable => 'indisponible';

  @override
  String get travelNoTrip => 'Pas de trajet';

  @override
  String travelMinutes(int minutes) {
    return '≈ $minutes min';
  }

  @override
  String travelHoursMinutes(int hours, String minutes) {
    return '≈ $hours h $minutes';
  }

  @override
  String travelDeparture(String time) {
    return 'Pars à $time';
  }

  @override
  String travelToward(String place) {
    return 'Vers $place';
  }

  @override
  String travelStripLabel(String duration, String time) {
    return '$duration · pars à $time';
  }

  @override
  String travelStripSemantics(String duration, String time) {
    return 'Trajet de $duration, départ à $time';
  }

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithDiscord => 'Continuer avec Discord';

  @override
  String get socialSignInFailed => 'Impossible d\'ouvrir la page de connexion.';

  @override
  String get errorConsentExpired =>
      'Cette demande d\'accès a expiré ou a déjà été traitée. Relance la connexion depuis ton assistant.';

  @override
  String get errorAssistantsUnavailable =>
      'Le branchement des assistants IA n\'est pas encore ouvert.';

  @override
  String get assistantTitle => 'Assistant IA';

  @override
  String get assistantProfileSubtitle =>
      'Brancher Claude, ChatGPT… sur ton agenda';

  @override
  String get assistantIntro =>
      'Un assistant IA branché sur Agora lit ton agenda et ceux de tes groupes comme l\'app te les montre, cherche des créneaux communs, crée tes rdv, en propose à un groupe et y répond — toujours à ton nom. Il ne modifie ni ne supprime rien.';

  @override
  String get assistantAddressTitle => 'Adresse du connecteur';

  @override
  String get assistantCopy => 'Copier';

  @override
  String get assistantCopied => 'Copié.';

  @override
  String get assistantClaudeAi =>
      'Dans claude.ai : Paramètres → Connecteurs → Ajouter un connecteur personnalisé, puis colle l\'adresse.';

  @override
  String get assistantClaudeCode =>
      'Dans Claude Code, puis /mcp → Authenticate :';

  @override
  String get assistantOthers =>
      'ChatGPT, Cursor, VS Code : la même adresse, dans leurs réglages de connecteurs MCP.';

  @override
  String get assistantGuide => 'Mode d\'emploi détaillé';

  @override
  String get assistantNoAddress =>
      'Cette version de l\'app ne connaît pas l\'adresse du serveur.';

  @override
  String get assistantGrantsTitle => 'Assistants autorisés';

  @override
  String get assistantRevokeImmediate => 'Retirer un accès le coupe aussitôt.';

  @override
  String get assistantNoGrant => 'Aucun assistant n\'a accès à ton agenda.';

  @override
  String assistantGrantedOn(String date) {
    return 'Autorisé le $date';
  }

  @override
  String get assistantRevoke => 'Retirer';

  @override
  String get assistantRevokeTitle => 'Retirer l\'accès ?';

  @override
  String assistantRevokeBody(String name) {
    return '$name ne pourra plus lire ton agenda ni agir pour toi. Tu pourras l\'autoriser de nouveau depuis l\'assistant.';
  }

  @override
  String get assistantRevoked => 'Accès retiré.';

  @override
  String get assistantUnnamed => 'Assistant sans nom';

  @override
  String get assistantLocalTool =>
      'un outil de cet ordinateur (Claude Code, Cursor, VS Code…)';

  @override
  String get consentTitle => 'Autoriser un assistant';

  @override
  String consentQuestion(String assistant) {
    return 'Autoriser $assistant à accéder à ton agenda Agora ?';
  }

  @override
  String consentPresentsAs(String name) {
    return 'Il se présente comme « $name ».';
  }

  @override
  String get consentCanTitle => 'Il pourra :';

  @override
  String get consentCanRead =>
      'lire ton agenda et celui de tes groupes, comme l\'app te les montre ;';

  @override
  String get consentCanSlots => 'chercher des créneaux communs ;';

  @override
  String get consentCanWrite =>
      'créer un rdv dans ton agenda, proposer un rdv à un de tes groupes, répondre à un rdv de groupe.';

  @override
  String get consentCannotTitle => 'Il ne pourra pas :';

  @override
  String get consentCannot =>
      'modifier ni supprimer un rdv, ni toucher à tes groupes, à ton partage ou à ton compte.';

  @override
  String get consentWarning =>
      'N\'autorise qu\'un assistant que tu utilises toi-même. Tu pourras retirer l\'accès à tout moment : Profil → Assistant IA.';

  @override
  String consentAccount(String email) {
    return 'Compte : $email';
  }

  @override
  String get consentNotMe => 'Ce n\'est pas moi';

  @override
  String get consentApprove => 'Autoriser';

  @override
  String get consentDeny => 'Refuser';

  @override
  String get consentHandedOver => 'Retour vers l\'assistant…';

  @override
  String get consentHandOverFailed =>
      'Le retour vers l\'assistant n\'a pas pu s\'ouvrir. Relance la connexion depuis l\'assistant.';

  @override
  String get consentDenied => 'Accès refusé.';

  @override
  String consentUnknownAssistant(String host) {
    return 'Accès refusé : cette demande ne vient pas d\'un assistant reconnu ($host).';
  }

  @override
  String get consentHome => 'Retour à l\'accueil';

  @override
  String get shareDetailsAssistantHint =>
      'Avec « Tout », les membres voient titres et lieux, y compris par l\'assistant IA qu\'ils ont branché sur Agora.';

  @override
  String get errorInvalidTwinLink => 'Ce lien de jumelage n\'est pas valable.';

  @override
  String get twinMenu => 'Jumelage';

  @override
  String get twinTitle => 'Jumelage';

  @override
  String twinAlsoIn(String app) {
    return 'Ce groupe existe aussi dans $app.';
  }

  @override
  String get twinJoinButton => 'Rejoindre';

  @override
  String twinExplain(String app) {
    return 'Un jumeau est un groupe d\'une autre app. Ses membres y voient « Rejoindre aussi dans Agora », et ceux d\'ici « Rejoindre aussi dans $app ». Chacun rejoint lui-même : personne n\'est ajouté d\'office.';
  }

  @override
  String twinStartButton(String app) {
    return 'Jumeler avec $app';
  }

  @override
  String twinPending(String app) {
    return 'En attente de la réponse de $app. Si elle ne vient pas, relance le jumelage.';
  }

  @override
  String get twinRestartButton => 'Relancer';

  @override
  String twinLinked(String app) {
    return 'Jumelé avec un groupe $app.';
  }

  @override
  String get twinUnlinkButton => 'Défaire le jumelage';

  @override
  String twinUnlinkTitle(String app) {
    return 'Défaire le jumelage avec $app ?';
  }

  @override
  String twinUnlinkBody(String app) {
    return 'Le code donné à $app n\'ouvrira plus ce groupe. Dans $app, le bouton restera affiché jusqu\'à ce qu\'on l\'y retire.';
  }

  @override
  String get twinUnlinked => 'Jumelage défait.';

  @override
  String twinRequestTitle(String app, String name) {
    return 'Le groupe $app « $name » propose un jumelage.';
  }

  @override
  String twinRequestTitleUnnamed(String app) {
    return 'Un groupe $app propose un jumelage.';
  }

  @override
  String get twinChooseGroup => 'Avec quel groupe Agora ?';

  @override
  String get twinNewGroup => 'Un nouveau groupe';

  @override
  String get twinConfirmButton => 'Jumeler';

  @override
  String twinResponseQuestion(String group, String app) {
    return 'Relier « $group » au groupe $app choisi ?';
  }

  @override
  String get twinLinkButton => 'Relier';

  @override
  String get twinResponseUnknown =>
      'Cette réponse ne correspond à aucun jumelage lancé depuis cet appareil. Relance le jumelage depuis le menu du groupe.';

  @override
  String get twinSaved => 'Jumelage enregistré.';

  @override
  String twinOpenFailed(String app) {
    return 'Impossible d\'ouvrir $app. Le jumelage est enregistré ici ; relance-le depuis le menu du groupe pour finir.';
  }

  @override
  String get twinRequestJoinButton => 'Demander à rejoindre';

  @override
  String twinExplainRequest(String app) {
    return 'Un jumeau est un groupe d\'une autre app. Ses membres y voient « Rejoindre aussi dans Agora », et ceux d\'ici « Demander à rejoindre dans $app » : le créateur du cercle $app accepte ou refuse chaque demande.';
  }

  @override
  String eventLinkFrom(String app) {
    return 'Préparé dans $app : vérifie le rdv avant de l\'enregistrer.';
  }

  @override
  String eventLinkNotMember(String group, String app) {
    return 'Tu n\'es pas encore dans le groupe « $group » : rejoins-le, puis rouvre le lien depuis $app pour lui proposer le rdv.';
  }

  @override
  String get eventLinkJoinButton => 'Rejoindre le groupe';

  @override
  String get eventLinkInvalid =>
      'Ce lien de rdv n\'est pas valable. Rouvre-le depuis l\'app qui l\'a préparé.';

  @override
  String get eventProposedToGroup =>
      'Proposé au groupe : ses membres le voient et y répondent.';

  @override
  String get errorTwinExists =>
      'Ce groupe est déjà jumelé avec un autre groupe de cette app. Défais d\'abord ce jumelage depuis le menu du groupe.';

  @override
  String get newContactTitle => 'Nouveau proche';

  @override
  String get contactNameLabel => 'Nom du proche';

  @override
  String get contactCalendarHint =>
      'Visible de toi seul : ses repos et son anniversaire ne comptent jamais comme tes créneaux pris.';

  @override
  String get contactCalendarsTitle => 'Proches';

  @override
  String get newContactButton => 'Ajouter un proche';

  @override
  String get newContactHint => 'Ses repos, son anniversaire : pour toi seul';

  @override
  String get contactSaved => 'Proche ajouté.';

  @override
  String get contactCalendarSubtitle => 'Pour toi seul';

  @override
  String get importForContactLabel => 'Le planning d\'un proche';

  @override
  String get importForContactHint =>
      'Visible de toi seul, jamais compté comme tes créneaux pris.';

  @override
  String get navSocial => 'Social';

  @override
  String get navMe => 'Moi';

  @override
  String get socialAddButton => 'Ajouter';

  @override
  String get upcomingTitle => 'À venir';

  @override
  String daysAwayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dans $count jours',
      one: 'Demain',
      zero: 'Aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get contactsEmpty =>
      'Note les repos et l\'anniversaire de tes proches : tu es seul à les voir.';

  @override
  String get contactImportedSubtitle => 'Planning importé, pour toi seul';

  @override
  String get contactNowTitle => 'En ce moment';

  @override
  String get contactNothingNow => 'Rien de noté en ce moment.';

  @override
  String contactUntil(String title, String time) {
    return '$title, jusqu\'à $time';
  }

  @override
  String contactNext(String title, String when) {
    return 'Ensuite : $title, $when';
  }

  @override
  String get contactShortcutsTitle => 'Ajouter vite';

  @override
  String get shortcutBirthday => 'Anniversaire';

  @override
  String get shortcutWorkHours => 'Horaires de travail';

  @override
  String get shortcutImport => 'Importer son planning';

  @override
  String birthdayEventTitle(String name) {
    return 'Anniversaire de $name';
  }

  @override
  String get workEventTitle => 'Travail';

  @override
  String get shortcutDayOff => 'Congé';

  @override
  String get dayOffEventTitle => 'Congé';

  @override
  String get contactRestToday => 'Repos aujourd\'hui.';

  @override
  String get contactFormDateLabel => 'Date';

  @override
  String get dayOffFromLabel => 'Du';

  @override
  String get dayOffToLabel => 'Au';

  @override
  String get workDaysLabel => 'Jours travaillés';

  @override
  String get workFromLabel => 'De';

  @override
  String get workToLabel => 'À';

  @override
  String workEndsNextDay(String time) {
    return '$time (le lendemain)';
  }

  @override
  String get workStartsOnLabel => 'À partir du';

  @override
  String get workUntilLabel => 'Jusqu\'au';

  @override
  String get workUntilNone => 'Pas de date de fin';

  @override
  String get validationWorkHours =>
      'L\'heure de fin doit différer de celle du début.';

  @override
  String get validationWorkUntil =>
      'La fin doit suivre le premier jour travaillé.';

  @override
  String get contactLinkTitle => 'Membre de tes groupes';

  @override
  String get contactLinkedHint =>
      'Son nom suit son profil, et ce que ce membre partage dans tes groupes s\'affiche ici.';

  @override
  String get contactNotLinkedHint =>
      'Relie ce proche à un membre de tes groupes pour voir ce que ce membre y partage.';

  @override
  String get contactLinkButton => 'Relier';

  @override
  String get contactUnlinkButton => 'Délier';

  @override
  String get contactPickMemberTitle => 'Relier à un membre';

  @override
  String get contactPickMemberEmpty => 'Aucun membre de tes groupes à relier.';

  @override
  String get contactLinkedSaved => 'Proche relié.';

  @override
  String get contactUnlinkedSaved => 'Lien retiré.';

  @override
  String get contactSharedTitle => 'Dans tes groupes, 7 prochains jours';

  @override
  String get contactSharedEmpty => 'Rien de partagé ces 7 prochains jours.';

  @override
  String get calendarNameFollowsProfile =>
      'Son nom suit celui de son profil Agora.';

  @override
  String get memberAddContact => 'Ajouter à mes proches';

  @override
  String get memberOpenContact => 'Voir sa page de proche';

  @override
  String get memberIsContact => 'dans tes proches';

  @override
  String get errorNotCoMember =>
      'Cette personne ne partage plus de groupe avec toi.';

  @override
  String get errorContactAlreadyLinked =>
      'Cette personne est déjà reliée à un autre de tes proches.';

  @override
  String contactImportedName(String name) {
    return 'Planning de $name';
  }

  @override
  String get contactUpcomingTitle => 'Les 30 prochains jours';

  @override
  String get contactNothingUpcoming =>
      'Rien de noté pour les 30 prochains jours.';

  @override
  String get contactAddEventButton => 'Ajouter';

  @override
  String get contactEditTooltip => 'Modifier le proche';

  @override
  String get repeatDaysLabel => 'Les jours';

  @override
  String get repeatIntervalLabel => 'Rythme';

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndLabel => 'Fin de la répétition';

  @override
  String get repeatEndNever => 'Jamais';

  @override
  String repeatEndOn(String date) {
    return 'Le $date';
  }

  @override
  String get repeatEndClearTooltip => 'Sans fin';

  @override
  String get meSettingsTitle => 'Réglages';

  @override
  String get meConnectionsTitle => 'Connexions';

  @override
  String get meAccountTitle => 'Compte';

  @override
  String get editNameTooltip => 'Changer ton nom';

  @override
  String timezoneMatchesDevice(String zone) {
    return '$zone, celui de cet appareil';
  }

  @override
  String get calendarsTileSubtitle => 'Créer, importer, couleurs et partage';

  @override
  String get assistantConnectTitle => 'Brancher un assistant';

  @override
  String get viewThreeDays => '3 jours';

  @override
  String get viewMenuTooltip => 'Changer de vue';

  @override
  String get shownCalendarsTooltip => 'Agendas affichés';

  @override
  String get shownCalendarsTitle => 'Afficher dans mon agenda';

  @override
  String get shownCalendarsHint =>
      'Masquer un agenda ne change rien pour tes groupes.';

  @override
  String get eventEditButton => 'Modifier';

  @override
  String get dayEmpty => 'Rien de noté ce jour-là.';

  @override
  String groupMyShareChip(String level) {
    return 'Je partage : $level';
  }

  @override
  String groupNextEvent(String title, String when) {
    return 'Prochain : $title, $when';
  }

  @override
  String get shareInviteButton => 'Partager';

  @override
  String inviteShareLink(String group, String link) {
    return 'Rejoins « $group » sur Agora : $link';
  }

  @override
  String inviteShareCode(String group, String code) {
    return 'Rejoins « $group » sur Agora avec le code $code';
  }

  @override
  String get pasteTooltip => 'Coller';

  @override
  String get shareShortDetails => 'Tout';

  @override
  String get shareShortBusy => 'Occupé';

  @override
  String get shareShortNothing => 'Rien';

  @override
  String get errorInvalidProfileLink =>
      'Ce lien de profil n\'est plus valable.';

  @override
  String get errorOwnProfileLink =>
      'C\'est ton propre profil : partage ce lien à quelqu\'un d\'autre.';

  @override
  String get errorTooManyProfileLinks =>
      'Tu as déjà 20 liens de profil : supprime-en un avant d\'en créer un autre.';

  @override
  String get errorProfileTooLarge =>
      'Cet agenda contient trop de rdv à venir pour être copié d\'un coup.';

  @override
  String get errorContactNotNative =>
      'Cette personne est déjà l\'un de tes proches, avec un agenda importé : on ne peut pas y copier ses rdv.';

  @override
  String get profileLinksTitle => 'Partager mon profil';

  @override
  String get profileLinksTileSubtitle =>
      'Un lien ou un QR code pour qu\'on copie mes rdv';

  @override
  String get profileLinksIntro =>
      'Qui ouvre ton lien ou scanne le QR code crée un proche avec une copie de tes rdv à venir, au niveau de détail que tu choisis. Cette copie ne se met pas à jour, et le lien ne donne jamais accès à ton agenda en direct.';

  @override
  String get profileLinksEmpty => 'Aucun lien pour l\'instant.';

  @override
  String get profileLinkNew => 'Nouveau lien';

  @override
  String get profileLinkLabelField => 'Pour qui ?';

  @override
  String get profileLinkLabelHint => 'Par exemple : Marie';

  @override
  String get profileLinkLabelRequired => 'Donne un nom à ce lien.';

  @override
  String get profileLinkLevelQuestion => 'Que verra cette personne ?';

  @override
  String get profileLinkLevelHint =>
      'Les agendas et les rdv que tu as cachés ou réglés sur « occupé » restent plafonnés.';

  @override
  String get profileLinkCalendarsQuestion => 'Quels agendas ?';

  @override
  String get profileLinkCalendarsHint =>
      'Un agenda que tu ajouteras plus tard ne sera pas partagé par ce lien.';

  @override
  String get profileLinkCalendarsRequired => 'Choisis au moins un agenda.';

  @override
  String get profileLinkAllCalendars => 'Tous tes agendas';

  @override
  String get profileLinkNoCalendarLeft => 'Plus aucun agenda partagé';

  @override
  String profileLinkCalendarsLine(String names) {
    return 'Agendas : $names';
  }

  @override
  String get profileLinkCreateButton => 'Créer le lien';

  @override
  String get profileLinkSeesDetails => 'Voit les titres et les lieux';

  @override
  String get profileLinkSeesBusy => 'Voit seulement « occupé »';

  @override
  String get profileLinkQrLabel => 'QR code de ce lien de profil';

  @override
  String get profileLinkNoWebAddress =>
      'Cette version n\'a pas d\'adresse web : le lien n\'est pas disponible.';

  @override
  String profileLinkShareText(String link) {
    return 'Retrouve mon agenda sur Agora : $link';
  }

  @override
  String get profileLinkRevoke => 'Supprimer ce lien';

  @override
  String get profileLinkRevokeHint =>
      'Ce qui a déjà été copié reste chez les personnes concernées.';

  @override
  String get profileLinkRevoked => 'Lien supprimé.';

  @override
  String get openProfileTitle => 'Lien de profil';

  @override
  String openProfileQuestion(String name) {
    return 'Créer un proche pour $name ?';
  }

  @override
  String openProfileBody(String name) {
    return 'Une copie des rdv à venir de $name sera ajoutée à tes proches, au niveau de détail que cette personne a choisi. Elle ne se met pas à jour : rouvre le lien pour la rafraîchir.';
  }

  @override
  String get openProfileConfirm => 'Créer le proche';

  @override
  String openProfileDone(String name) {
    return '$name est dans tes proches.';
  }

  @override
  String get widgetEmptyDay => 'Rien de prévu';

  @override
  String get widgetStale => 'Ouvre Agora pour actualiser';

  @override
  String get widgetAllDay => 'Journée';
}
