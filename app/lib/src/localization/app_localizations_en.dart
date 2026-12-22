// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Agora';

  @override
  String get homeTagline => 'Your calendars, together.';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String get emailLabel => 'Email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHelper =>
      'At least 8 characters, with letters and numbers.';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get displayNameHelper => 'Shown to the members of your groups.';

  @override
  String get codeLabel => '6-digit code';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInButton => 'Sign in';

  @override
  String get forgotPasswordLink => 'Forgot your password?';

  @override
  String get noAccountPrompt => 'No account yet?';

  @override
  String get createAccountLink => 'Create an account';

  @override
  String get confirmEmailAction => 'Get a confirmation code';

  @override
  String get signUpTitle => 'Create an account';

  @override
  String get signUpButton => 'Create my account';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get signInLink => 'Sign in';

  @override
  String get verifyEmailTitle => 'Check your inbox';

  @override
  String verifyEmailInstructions(String email) {
    return 'Enter the 6-digit code sent to $email.';
  }

  @override
  String get verifyEmailExistingAccountHint =>
      'Does this address already have an account? No code will arrive: sign in, or use “Forgot password”.';

  @override
  String get verifyButton => 'Confirm';

  @override
  String get resendCodeButton => 'Resend the code';

  @override
  String get codeResent => 'New code sent.';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get forgotPasswordInstructions =>
      'Enter your email: if an account uses it, you will receive a code to choose a new password.';

  @override
  String get sendCodeButton => 'Send me a code';

  @override
  String get resetPasswordTitle => 'New password';

  @override
  String resetPasswordInstructions(String email) {
    return 'Enter the code sent to $email and choose a new password.';
  }

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get resetPasswordButton => 'Change password';

  @override
  String get profileLanguageLabel => 'Language';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get profileTimezoneLabel => 'Time zone';

  @override
  String get useDeviceTimezone => 'Use this device\'s';

  @override
  String get saveButton => 'Save';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get errorCaptchaFailed => 'The check failed. Try again in a moment.';

  @override
  String get deleteAccountLeftBehind =>
      'These events you proposed will stay with their groups, without an author, but with their text:';

  @override
  String deleteAccountLeftBehindItem(String title, String group) {
    return '$title — $group';
  }

  @override
  String deleteAccountLeftBehindMore(int count) {
    return 'and $count more';
  }

  @override
  String get deleteAccountAlsoEvents => 'Delete these events too';

  @override
  String get legalSectionTitle => 'Legal';

  @override
  String get legalPrivacy => 'Privacy policy';

  @override
  String get legalNotice => 'Legal notice';

  @override
  String get legalTerms => 'Terms of use';

  @override
  String get legalLinkFailed => 'Could not open this page.';

  @override
  String get signOutButton => 'Sign out';

  @override
  String get validationEmail => 'Invalid email address.';

  @override
  String get validationPasswordTooShort => 'At least 8 characters.';

  @override
  String get validationPasswordLettersDigits => 'Use both letters and numbers.';

  @override
  String get validationCode => 'The code has 6 digits.';

  @override
  String get validationDisplayName => 'Between 1 and 60 characters.';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get errorEmailNotConfirmed =>
      'Confirm your email first with the code we sent you.';

  @override
  String get errorEmailAlreadyRegistered =>
      'An account already uses this email. Sign in, or use “Forgot your password?”.';

  @override
  String get errorInvalidCode => 'Incorrect or expired code.';

  @override
  String get errorWeakPassword =>
      'Password too weak: at least 8 characters, with letters and numbers.';

  @override
  String get errorInvalidEmail => 'Invalid email address.';

  @override
  String get errorRateLimited =>
      'Too many attempts. Try again in a few minutes.';

  @override
  String get errorInvalidTimezone => 'Unknown time zone.';

  @override
  String get errorNetwork => 'Can\'t reach the server. Check your connection.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get deleteAccountButton => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your profile, calendars and events will be permanently erased. Groups you own go to another member; groups where you are alone are deleted. This cannot be undone.';

  @override
  String get deleteAccountConfirm => 'Delete permanently';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String get agendaTitle => 'Agenda';

  @override
  String get viewDay => 'Day';

  @override
  String get viewWeek => 'Week';

  @override
  String get viewMonth => 'Month';

  @override
  String get viewSchedule => 'Schedule';

  @override
  String get todayButton => 'Today';

  @override
  String get previousPeriod => 'Previous period';

  @override
  String get nextPeriod => 'Next period';

  @override
  String agendaPeriodSameMonth(
    String first,
    String last,
    String month,
    String year,
  ) {
    return '$month $first – $last, $year';
  }

  @override
  String agendaPeriodSameYear(String first, String last, String year) {
    return '$first – $last, $year';
  }

  @override
  String get newEventTooltip => 'New event';

  @override
  String get newEventTitle => 'New event';

  @override
  String get editEventTitle => 'Edit event';

  @override
  String get eventTitleLabel => 'Title';

  @override
  String get eventLocationLabel => 'Location';

  @override
  String get eventDescriptionLabel => 'Notes';

  @override
  String get allDayLabel => 'All day';

  @override
  String get startsLabel => 'Starts';

  @override
  String get endsLabel => 'Ends';

  @override
  String get repeatLabel => 'Repeat';

  @override
  String get repeatNever => 'Never';

  @override
  String get repeatDaily => 'Every day';

  @override
  String get repeatWeekly => 'Every week';

  @override
  String get repeatMonthly => 'Every month';

  @override
  String get repeatYearly => 'Every year';

  @override
  String get repeatAdvanced => 'Advanced rule (imported)';

  @override
  String get visibilityLabel => 'For the members of my groups';

  @override
  String get visibilityInherit => 'As the group allows';

  @override
  String get visibilityBusy => 'Busy, no details';

  @override
  String get visibilityInvisible => 'Invisible';

  @override
  String get deleteEventButton => 'Delete';

  @override
  String get validationTitle => 'Between 1 and 200 characters.';

  @override
  String get validationEndBeforeStart => 'The end must come after the start.';

  @override
  String get eventSaved => 'Event saved.';

  @override
  String get eventDeleted => 'Event deleted.';

  @override
  String get scopeTitle => 'Repeating event';

  @override
  String get scopeEditBody => 'Edit only this occurrence, or the whole series?';

  @override
  String get scopeDeleteBody =>
      'Delete only this occurrence, or the whole series?';

  @override
  String get scopeThisOccurrence => 'This occurrence';

  @override
  String get scopeWholeSeries => 'Whole series';

  @override
  String get noEventsInRange => 'No events in this period.';

  @override
  String get errorEventNotFound => 'This event no longer exists.';

  @override
  String get errorLastCalendar =>
      'Keep at least one calendar: that is where your new events go.';

  @override
  String get errorCalendarNotFound => 'This calendar no longer exists.';

  @override
  String get calendarsTitle => 'My calendars';

  @override
  String get newCalendarButton => 'New calendar';

  @override
  String get newCalendarTitle => 'New calendar';

  @override
  String get editCalendarTitle => 'Edit calendar';

  @override
  String get calendarNameLabel => 'Name';

  @override
  String get calendarColorLabel => 'Color';

  @override
  String calendarVisibilitySummary(String level) {
    return 'Groups: $level';
  }

  @override
  String get validationCalendarName => 'Between 1 and 60 characters.';

  @override
  String get calendarSaved => 'Calendar saved.';

  @override
  String get deleteCalendarButton => 'Delete calendar';

  @override
  String deleteCalendarTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String deleteCalendarBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count events will be deleted with it, permanently.',
      one: 'Its event will be deleted with it, permanently.',
      zero: 'It has no events.',
    );
    return '$_temp0';
  }

  @override
  String get calendarDeleted => 'Calendar deleted.';

  @override
  String get lastCalendarHint => 'Your only calendar cannot be deleted.';

  @override
  String get eventCalendarLabel => 'Calendar';

  @override
  String get scopeMoveBody => 'Move only this occurrence, or the whole series?';

  @override
  String get scopeCalendarMoveNote =>
      'Changing the calendar always applies to the whole series.';

  @override
  String similarEventsApply(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also apply to the next $count “$title”',
      one: 'Also apply to the next “$title”',
    );
    return '$_temp0';
  }

  @override
  String similarEventsSlot(String weekday, String time) {
    return 'Every $weekday at $time';
  }

  @override
  String similarEventsSlotAllDay(String weekday) {
    return 'Every $weekday';
  }

  @override
  String similarEventsCopies(String slot, String fields) {
    return '$slot · copies: $fields';
  }

  @override
  String similarEventsCopiesNothing(String slot) {
    return '$slot · copies what you change, except date and time';
  }

  @override
  String get similarFieldTitle => 'title';

  @override
  String get similarFieldLocation => 'location';

  @override
  String get similarFieldDescription => 'description';

  @override
  String get similarFieldVisibility => 'visibility';

  @override
  String get similarFieldCalendar => 'calendar';

  @override
  String get eventMoved => 'Event moved.';

  @override
  String get errorInvalidInvite =>
      'This invitation code is not valid: unknown, expired or used up.';

  @override
  String get errorNotGroupMember => 'You are not a member of this group.';

  @override
  String get errorNotGroupOwner => 'Only the group owner can do this.';

  @override
  String get errorInvalidMember => 'This person is not in the group.';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get groupsTitle => 'Groups';

  @override
  String get noGroups =>
      'No groups yet. Create one, or join a friend\'s with their code.';

  @override
  String get newGroupButton => 'New group';

  @override
  String get joinWithCodeButton => 'Join with a code';

  @override
  String get groupRoleOwner => 'Owner';

  @override
  String get groupRoleAdmin => 'Admin';

  @override
  String get groupRoleMember => 'Member';

  @override
  String groupMyShare(String level) {
    return 'You share: $level';
  }

  @override
  String get newGroupTitle => 'New group';

  @override
  String get groupNameLabel => 'Group name';

  @override
  String get groupDescriptionLabel => 'Description (optional)';

  @override
  String get validationGroupName => 'Between 1 and 60 characters.';

  @override
  String get createButton => 'Create';

  @override
  String get groupCreated => 'Group created.';

  @override
  String get joinTitle => 'Join a group';

  @override
  String get inviteCodeLabel => 'Invitation code';

  @override
  String get continueButton => 'Continue';

  @override
  String joinGroupQuestion(String name) {
    return 'Join “$name”?';
  }

  @override
  String joinMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get joinShareQuestion => 'What will other members see of your agenda?';

  @override
  String get shareDetails => 'Everything: titles and places';

  @override
  String get shareBusy => 'Busy, no details';

  @override
  String get shareNothing => 'Nothing';

  @override
  String get shareHint =>
      'You can change this at any time in the group. Calendars and events you hid stay hidden.';

  @override
  String get joinButton => 'Join';

  @override
  String get alreadyMember => 'You are already in this group.';

  @override
  String get openGroupButton => 'Open the group';

  @override
  String joinedGroup(String name) {
    return 'Welcome to “$name”!';
  }

  @override
  String get groupMembersTooltip => 'Members';

  @override
  String get inviteTooltip => 'Invite';

  @override
  String get memberYou => 'You';

  @override
  String get busyLabel => 'Busy';

  @override
  String get groupEventOwner => 'Group';

  @override
  String get renameGroup => 'Rename group';

  @override
  String get groupSaved => 'Group saved.';

  @override
  String get leaveGroup => 'Leave group';

  @override
  String leaveGroupTitle(String name) {
    return 'Leave “$name”?';
  }

  @override
  String get leaveGroupBody =>
      'You will no longer see the group\'s agenda, and the group will no longer see yours.';

  @override
  String get leftGroup => 'You left the group.';

  @override
  String get ownerMustTransfer =>
      'Hand the group over to another member before leaving it.';

  @override
  String get deleteGroup => 'Delete group';

  @override
  String deleteGroupTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get deleteGroupBody =>
      'The group disappears for all its members. Their personal agendas are not affected.';

  @override
  String get groupDeleted => 'Group deleted.';

  @override
  String get membersTitle => 'Members';

  @override
  String get myShareLabel => 'What I share with this group';

  @override
  String memberShares(String level) {
    return 'Shares: $level';
  }

  @override
  String get makeAdmin => 'Make admin';

  @override
  String get removeAdmin => 'Remove admin role';

  @override
  String get transferGroup => 'Hand over the group';

  @override
  String transferTitle(String name) {
    return 'Hand the group over to $name?';
  }

  @override
  String transferBody(String name) {
    return '$name will become the owner; you will stay an admin.';
  }

  @override
  String get removeMember => 'Remove from group';

  @override
  String removeMemberTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get memberRemoved => 'Member removed.';

  @override
  String get roleChanged => 'Role updated.';

  @override
  String get groupTransferred => 'Group handed over.';

  @override
  String get shareSaved => 'Sharing saved.';

  @override
  String inviteTitle(String name) {
    return 'Invite to “$name”';
  }

  @override
  String inviteCodeHint(String date) {
    return 'Anyone with this code can join the group until $date.';
  }

  @override
  String get copyCode => 'Copy code';

  @override
  String get copyLink => 'Copy link';

  @override
  String get codeCopied => 'Code copied.';

  @override
  String get linkCopied => 'Link copied.';

  @override
  String get revokeInvite => 'Disable this code';

  @override
  String get inviteRevoked => 'Code disabled.';

  @override
  String get errorInvalidFeedUrl =>
      'This is not a valid calendar link: it must start with https:// or webcal://.';

  @override
  String get errorTooManyFeeds =>
      'You have already imported 10 calendars: delete one to add another.';

  @override
  String get importCalendarTitle => 'Import a calendar';

  @override
  String get importCalendarHint => 'Google, Outlook, Apple… via its iCal link';

  @override
  String get importCalendarButton => 'Import';

  @override
  String get importUrlLabel => 'Calendar iCal link';

  @override
  String get importUrlPrivacy =>
      'This link opens your whole calendar: it stays on Agora\'s server, which never shows it to anyone, not even your groups.';

  @override
  String get validationFeedUrl =>
      'Paste a link starting with https:// or webcal://, without spaces.';

  @override
  String get importHelpTitle => 'Where do I find this link?';

  @override
  String get importHelpGoogle =>
      'On a computer: Settings → your calendar → Integrate calendar → “Secret address in iCal format”.';

  @override
  String get importHelpOutlook =>
      'Settings → Calendar → Shared calendars → Publish a calendar → pick the calendar, then copy the ICS link.';

  @override
  String get importHelpApple =>
      'Calendar app → share the calendar → tick “Public Calendar” → copy the webcal:// link.';

  @override
  String get importHelpRefresh =>
      'Agora re-reads the calendar every 30 minutes. Its events are read-only: edit them in the original calendar.';

  @override
  String get calendarImported =>
      'Calendar imported: its events will appear in a moment.';

  @override
  String get importedCalendarLabel => 'Imported via iCal link';

  @override
  String get syncNowButton => 'Sync now';

  @override
  String get syncRequested => 'Sync requested.';

  @override
  String get syncPending => 'First sync in progress…';

  @override
  String syncedAt(String when) {
    return 'Synced $when';
  }

  @override
  String get syncErrorUnreachable => 'Link unreachable for now; retrying soon.';

  @override
  String get syncErrorTimeout =>
      'The calendar\'s server isn\'t responding; retrying soon.';

  @override
  String get syncErrorNotFound =>
      'Link not found: the calendar was deleted or its link changed.';

  @override
  String get syncErrorForbidden =>
      'Access denied: this link is no longer valid.';

  @override
  String get syncErrorHttp =>
      'The calendar\'s server returned an error; retrying soon.';

  @override
  String get syncErrorTooLarge => 'Calendar too large (over 5 MB).';

  @override
  String get syncErrorNotCalendar =>
      'This link doesn\'t lead to an iCal calendar.';

  @override
  String get syncErrorBlockedAddress =>
      'This link leads to a private address, which Agora refuses.';

  @override
  String get syncErrorTooManyEvents =>
      'Calendar too busy: over 5,000 events to import.';

  @override
  String get syncErrorUnknown => 'The last sync failed.';

  @override
  String get importedEventReadOnly =>
      'Imported event: edit it in the original calendar. Here you choose what your groups see of it.';

  @override
  String get importedEventSeriesNote => 'Applies to the whole series.';

  @override
  String get eventVisibilitySaved => 'Setting saved.';

  @override
  String get proposeEventButton => 'Propose an event';

  @override
  String get eventProposed => 'Event proposed to the group.';

  @override
  String get myResponseLabel => 'My answer';

  @override
  String get responseYes => 'Going';

  @override
  String get responseMaybe => 'Maybe';

  @override
  String get responseNo => 'Not going';

  @override
  String get responseNone => 'No answer';

  @override
  String get responsesTitle => 'Answers';

  @override
  String responseSectionTitle(String label, int count) {
    return '$label · $count';
  }

  @override
  String proposedBy(String name) {
    return 'Proposed by $name';
  }

  @override
  String get responseSaved => 'Answer saved.';

  @override
  String get responseRemoved => 'Answer removed.';

  @override
  String get occurrenceResponseNote =>
      'Repeating event: your answer applies to this date.';

  @override
  String get proposedByMe => 'Proposed by you';

  @override
  String get findSlotTooltip => 'Find a time';

  @override
  String get findSlotTitle => 'Common free times';

  @override
  String get slotDurationLabel => 'Duration';

  @override
  String get slotPeriodLabel => 'Period';

  @override
  String slotPeriodDays(int count) {
    return 'Next $count days';
  }

  @override
  String get slotNotBeforeLabel => 'Not before';

  @override
  String get slotNotAfterLabel => 'Not after';

  @override
  String get slotWeekendsLabel => 'Include weekends';

  @override
  String get slotAllDayLabel => 'All-day events count as busy';

  @override
  String get slotMembersLabel => 'Who must be there';

  @override
  String slotInvisibleNote(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$names don\'t share their calendars with the group: they always look free.',
      one:
          '$names doesn\'t share their calendar with the group: they always look free.',
    );
    return '$_temp0';
  }

  @override
  String get slotsHint =>
      'Only what each member shares with the group counts; a group event takes up the time.';

  @override
  String get slotsNone => 'No time free for everyone in this period.';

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
    return '$hours h $minutes min';
  }

  @override
  String get slotMoreCriteria => 'Hours, days and members';

  @override
  String get errorNotGroupAdmin => 'Only an admin of the group can do this.';

  @override
  String get errorDiscordAlreadyLinked =>
      'This Discord account is already linked to another Agora account.';

  @override
  String get discordSectionTitle => 'Discord';

  @override
  String discordAccountLinked(String name) {
    return 'Linked to $name';
  }

  @override
  String get discordAccountNotLinked =>
      'Link your Discord account to use /agenda and /free with the Agora bot.';

  @override
  String get discordLinkButton => 'Link Discord';

  @override
  String get discordUnlinkButton => 'Unlink';

  @override
  String get discordLinkFailed => 'Could not open Discord.';

  @override
  String get googleSectionTitle => 'Google';

  @override
  String googleAccountLinked(String account) {
    return 'Linked to $account';
  }

  @override
  String googleAccountOnlyWayIn(String account) {
    return 'You sign in with $account.';
  }

  @override
  String get googleAccountNotLinked =>
      'Link your Google account to sign in with one tap.';

  @override
  String get googleLinkButton => 'Link Google';

  @override
  String get googleUnlinkButton => 'Unlink';

  @override
  String get googleLinkFailed => 'Could not open Google.';

  @override
  String get errorGoogleAlreadyLinked =>
      'This Google account is already linked to another Agora account.';

  @override
  String get errorLastSignInMethod =>
      'This is your only way to sign in: it can\'t be unlinked.';

  @override
  String get groupDiscordMenu => 'Discord channel';

  @override
  String get discordChannelTitle => 'Discord channel';

  @override
  String get discordChannelNone =>
      'No Discord channel is linked to this group.';

  @override
  String get discordChannelAskAdmin => 'An admin of the group can link one.';

  @override
  String discordChannelLinked(String name) {
    return 'Linked to #$name';
  }

  @override
  String get discordChannelLinkedUnnamed => 'Linked to a Discord channel';

  @override
  String get discordLinkSteps =>
      'Add the bot to your server, then create a code and type the command in the channel you want. You need to be able to manage that channel.';

  @override
  String get discordInviteBot => 'Add the bot to a server';

  @override
  String get discordCreateCode => 'Create a link code';

  @override
  String get discordCodeInstructions =>
      'Within 10 minutes, type in the channel to link:';

  @override
  String discordLinkCommand(String code) {
    return '/link $code';
  }

  @override
  String get discordCopyCommand => 'Copy';

  @override
  String get discordCommandCopied => 'Command copied.';

  @override
  String get discordCheckLink => 'I typed the command';

  @override
  String get discordRecapLabel => 'Recap in the channel';

  @override
  String get discordRecapOff => 'None';

  @override
  String get discordRecapDaily => 'Daily';

  @override
  String get discordRecapWeekly => 'Weekly';

  @override
  String get discordRecapDay => 'Day';

  @override
  String get discordRecapHour => 'Time';

  @override
  String discordRecapHourValue(int hour) {
    return '$hour:00';
  }

  @override
  String discordRecapTimezone(String timezone) {
    return 'Times in $timezone';
  }

  @override
  String get discordReminderLabel => 'Reminder before group events';

  @override
  String get discordReminderOff => 'None';

  @override
  String get discordReminder15 => '15 min before';

  @override
  String get discordReminder60 => '1 h before';

  @override
  String get discordReminder1440 => 'The day before';

  @override
  String get discordPublicNotice =>
      'Everyone in the channel sees recaps and reminders, including people outside the group: group events appear in full, personal events only as \"busy\".';

  @override
  String get discordSaved => 'Settings saved.';

  @override
  String get discordUnlinkChannel => 'Unlink the channel';

  @override
  String get goThereButton => 'Get there';

  @override
  String get goThereTitle => 'Get there by public transport';

  @override
  String goThereArriveBy(String when) {
    return 'To arrive on $when';
  }

  @override
  String get goThereOriginLabel => 'Start from';

  @override
  String get goThereOriginHelper =>
      'Empty: from where you are. An address typed here isn\'t saved.';

  @override
  String get goThereFromMyPosition => 'From where I am';

  @override
  String get goThereCitymapper => 'Citymapper';

  @override
  String get goThereGoogleMaps => 'Google Maps';

  @override
  String get goThereGoogleNote =>
      'In Google Maps, set the arrival time yourself: the link cannot carry it.';

  @override
  String get goThereOtherApp => 'Another maps app';

  @override
  String get goThereFailed => 'No app could open the route.';

  @override
  String get travelTitle => 'Travel';

  @override
  String get travelTileNoHome => 'No home set';

  @override
  String get travelHomeTitle => 'Home';

  @override
  String get travelNoHome =>
      'No home saved: “Get there” starts from where you are.';

  @override
  String get travelClearHome => 'Forget my home';

  @override
  String get travelHomeSearchLabel => 'Search for an address';

  @override
  String get travelHomeSearchHelper =>
      'An address in France, picked from the suggestions.';

  @override
  String get travelNoAddressFound =>
      'No address found. Try with the number, street and town.';

  @override
  String get travelHomeSaved => 'Home saved.';

  @override
  String get travelHomeCleared => 'Home forgotten.';

  @override
  String get travelHomePrivacy =>
      'Only you can see your home and your trips: not your groups, Discord or an AI assistant. To work out a trip, the app sends IGN the event\'s place, never its title, and your home rounded to about a hundred metres. Addresses and routes: IGN Géoplateforme.';

  @override
  String get travelTimesTitle => 'Travel time';

  @override
  String get travelModeAuto => 'Auto';

  @override
  String get travelModeCar => 'Car';

  @override
  String get travelModeWalk => 'Walk';

  @override
  String get travelModeAutoHelper =>
      'Auto: walk up to a quarter of an hour, otherwise drive. IGN durations ignore traffic: an estimate.';

  @override
  String get travelShowInAgenda => 'Trips in the agenda';

  @override
  String get travelShowInAgendaHelper =>
      'A band before each event that has a place, in day, week and schedule views.';

  @override
  String get travelSetHomeHint => 'Set your home to see the travel time';

  @override
  String get travelComputing => 'Working out the trip…';

  @override
  String get travelPlaceUnknown =>
      'Place not recognised for the trip: add the town to the event\'s place.';

  @override
  String get travelNoRoute => 'no route';

  @override
  String get travelUnavailable => 'unavailable';

  @override
  String get travelNoTrip => 'No trip';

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
    return 'Leave at $time';
  }

  @override
  String travelToward(String place) {
    return 'To $place';
  }

  @override
  String travelStripLabel(String duration, String time) {
    return '$duration · leave at $time';
  }

  @override
  String travelStripSemantics(String duration, String time) {
    return '$duration trip, leaving at $time';
  }

  @override
  String get orDivider => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithDiscord => 'Continue with Discord';

  @override
  String get socialSignInFailed => 'Could not open the sign-in page.';

  @override
  String get errorConsentExpired =>
      'This access request has expired or was already handled. Start the connection again from your assistant.';

  @override
  String get errorAssistantsUnavailable =>
      'Connecting AI assistants isn\'t open yet.';

  @override
  String get assistantTitle => 'AI assistant';

  @override
  String get assistantProfileSubtitle =>
      'Connect Claude, ChatGPT… to your agenda';

  @override
  String get assistantIntro =>
      'An AI assistant connected to Agora reads your agenda and your groups\' as the app shows them to you, finds common free slots, creates your events, proposes events to a group and answers them — always on your behalf. It never edits or deletes anything.';

  @override
  String get assistantAddressTitle => 'Connector address';

  @override
  String get assistantCopy => 'Copy';

  @override
  String get assistantCopied => 'Copied.';

  @override
  String get assistantClaudeAi =>
      'In claude.ai: Settings → Connectors → Add custom connector, then paste the address.';

  @override
  String get assistantClaudeCode => 'In Claude Code, then /mcp → Authenticate:';

  @override
  String get assistantOthers =>
      'ChatGPT, Cursor, VS Code: the same address, in their MCP connector settings.';

  @override
  String get assistantGuide => 'Detailed guide';

  @override
  String get assistantNoAddress =>
      'This version of the app doesn\'t know the server address.';

  @override
  String get assistantGrantsTitle => 'Authorized assistants';

  @override
  String get assistantRevokeImmediate => 'Removing access cuts it off at once.';

  @override
  String get assistantNoGrant => 'No assistant has access to your agenda.';

  @override
  String assistantGrantedOn(String date) {
    return 'Authorized on $date';
  }

  @override
  String get assistantRevoke => 'Remove';

  @override
  String get assistantRevokeTitle => 'Remove access?';

  @override
  String assistantRevokeBody(String name) {
    return '$name will no longer read your agenda or act for you. You can authorize it again from the assistant.';
  }

  @override
  String get assistantRevoked => 'Access removed.';

  @override
  String get assistantUnnamed => 'Unnamed assistant';

  @override
  String get assistantLocalTool =>
      'a tool on this computer (Claude Code, Cursor, VS Code…)';

  @override
  String get consentTitle => 'Authorize an assistant';

  @override
  String consentQuestion(String assistant) {
    return 'Allow $assistant to access your Agora agenda?';
  }

  @override
  String consentPresentsAs(String name) {
    return 'It introduces itself as \"$name\".';
  }

  @override
  String get consentCanTitle => 'It will be able to:';

  @override
  String get consentCanRead =>
      'read your agenda and your groups\', as the app shows them to you;';

  @override
  String get consentCanSlots => 'look for common free slots;';

  @override
  String get consentCanWrite =>
      'create an event in your agenda, propose an event to one of your groups, answer a group event.';

  @override
  String get consentCannotTitle => 'It won\'t be able to:';

  @override
  String get consentCannot =>
      'edit or delete an event, or touch your groups, your sharing or your account.';

  @override
  String get consentWarning =>
      'Only authorize an assistant you use yourself. You can remove access at any time: Profile → AI assistant.';

  @override
  String consentAccount(String email) {
    return 'Account: $email';
  }

  @override
  String get consentNotMe => 'Not me';

  @override
  String get consentApprove => 'Authorize';

  @override
  String get consentDeny => 'Deny';

  @override
  String get consentHandedOver => 'Returning to the assistant…';

  @override
  String get consentHandOverFailed =>
      'The way back to the assistant couldn\'t open. Start the connection again from the assistant.';

  @override
  String get consentDenied => 'Access denied.';

  @override
  String consentUnknownAssistant(String host) {
    return 'Access denied: this request doesn\'t come from a recognized assistant ($host).';
  }

  @override
  String get consentHome => 'Back to home';

  @override
  String get shareDetailsAssistantHint =>
      'With \"Everything\", members see titles and places, including through the AI assistant they connected to Agora.';

  @override
  String get errorInvalidTwinLink => 'This twin link is not valid.';

  @override
  String get twinMenu => 'Twin groups';

  @override
  String get twinTitle => 'Twin groups';

  @override
  String twinAlsoIn(String app) {
    return 'This group also exists in $app.';
  }

  @override
  String get twinJoinButton => 'Join';

  @override
  String twinExplain(String app) {
    return 'A twin is a group in another app. Its members see “Join in Agora too”, and members here see “Join in $app too”. Everyone joins on their own: nobody is added for them.';
  }

  @override
  String twinStartButton(String app) {
    return 'Twin with $app';
  }

  @override
  String twinPending(String app) {
    return 'Waiting for $app to answer. If it doesn\'t come, start again.';
  }

  @override
  String get twinRestartButton => 'Start again';

  @override
  String twinLinked(String app) {
    return 'Twinned with a group in $app.';
  }

  @override
  String get twinUnlinkButton => 'Unlink';

  @override
  String twinUnlinkTitle(String app) {
    return 'Unlink from $app?';
  }

  @override
  String twinUnlinkBody(String app) {
    return 'The code given to $app will no longer open this group. In $app, the button stays until someone removes it there.';
  }

  @override
  String get twinUnlinked => 'Twin removed.';

  @override
  String twinRequestTitle(String app, String name) {
    return 'The $app group “$name” suggests twinning.';
  }

  @override
  String twinRequestTitleUnnamed(String app) {
    return 'A group in $app suggests twinning.';
  }

  @override
  String get twinChooseGroup => 'With which Agora group?';

  @override
  String get twinNewGroup => 'A new group';

  @override
  String get twinConfirmButton => 'Twin';

  @override
  String twinResponseQuestion(String group, String app) {
    return 'Link “$group” to the chosen $app group?';
  }

  @override
  String get twinLinkButton => 'Link';

  @override
  String get twinResponseUnknown =>
      'This answer matches no twinning started from this device. Start again from the group menu.';

  @override
  String get twinSaved => 'Twin saved.';

  @override
  String twinOpenFailed(String app) {
    return 'Couldn\'t open $app. The twin is saved here; start again from the group menu to finish.';
  }

  @override
  String get twinRequestJoinButton => 'Ask to join';

  @override
  String twinExplainRequest(String app) {
    return 'A twin is a group in another app. Its members see “Join in Agora too”, and members here see “Ask to join in $app”: the creator of the $app circle accepts or declines each request.';
  }

  @override
  String eventLinkFrom(String app) {
    return 'Prepared in $app: check the event before saving it.';
  }

  @override
  String eventLinkNotMember(String group, String app) {
    return 'You\'re not in the group “$group” yet: join it, then open the link again from $app to propose the event.';
  }

  @override
  String get eventLinkJoinButton => 'Join the group';

  @override
  String get eventLinkInvalid =>
      'This event link isn\'t valid. Open it again from the app that prepared it.';

  @override
  String get eventProposedToGroup =>
      'Proposed to the group: its members see it and reply.';

  @override
  String get errorTwinExists =>
      'This group is already twinned with another group in that app. Unlink it first from the group menu.';

  @override
  String get newContactTitle => 'New close one';

  @override
  String get contactNameLabel => 'Their name';

  @override
  String get contactCalendarHint =>
      'Visible to you only: their days off and birthday never count as your busy times.';

  @override
  String get contactCalendarsTitle => 'Close ones';

  @override
  String get newContactButton => 'Add a close one';

  @override
  String get newContactHint => 'Their days off, their birthday: just for you';

  @override
  String get contactSaved => 'Close one added.';

  @override
  String get contactCalendarSubtitle => 'Just for you';

  @override
  String get importForContactLabel => 'A close one\'s schedule';

  @override
  String get importForContactHint =>
      'Visible to you only, never counted as your busy times.';

  @override
  String get navSocial => 'Social';

  @override
  String get navMe => 'Me';

  @override
  String get socialAddButton => 'Add';

  @override
  String get upcomingTitle => 'Coming up';

  @override
  String daysAwayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get contactsEmpty =>
      'Note your close ones\' days off and birthdays: only you can see them.';

  @override
  String get contactImportedSubtitle => 'Imported schedule, just for you';

  @override
  String get contactNowTitle => 'Right now';

  @override
  String get contactNothingNow => 'Nothing noted right now.';

  @override
  String contactUntil(String title, String time) {
    return '$title, until $time';
  }

  @override
  String contactNext(String title, String when) {
    return 'Next: $title, $when';
  }

  @override
  String get contactShortcutsTitle => 'Quick add';

  @override
  String get shortcutBirthday => 'Birthday';

  @override
  String get shortcutWorkHours => 'Work hours';

  @override
  String get shortcutImport => 'Import their schedule';

  @override
  String birthdayEventTitle(String name) {
    return '$name\'s birthday';
  }

  @override
  String get workEventTitle => 'Work';

  @override
  String get shortcutDayOff => 'Time off';

  @override
  String get dayOffEventTitle => 'Time off';

  @override
  String get contactRestToday => 'Not working today.';

  @override
  String get contactFormDateLabel => 'Date';

  @override
  String get dayOffFromLabel => 'From';

  @override
  String get dayOffToLabel => 'To';

  @override
  String get workDaysLabel => 'Working days';

  @override
  String get workFromLabel => 'From';

  @override
  String get workToLabel => 'To';

  @override
  String workEndsNextDay(String time) {
    return '$time (next day)';
  }

  @override
  String get workStartsOnLabel => 'Starting';

  @override
  String get workUntilLabel => 'Until';

  @override
  String get workUntilNone => 'No end date';

  @override
  String get validationWorkHours =>
      'The end time must differ from the start time.';

  @override
  String get validationWorkUntil =>
      'The end must come after the first working day.';

  @override
  String get contactLinkTitle => 'Member of your groups';

  @override
  String get contactLinkedHint =>
      'Their name follows their profile, and what they share in your groups shows here.';

  @override
  String get contactNotLinkedHint =>
      'Link this close one to a member of your groups to see what they share there.';

  @override
  String get contactLinkButton => 'Link';

  @override
  String get contactUnlinkButton => 'Unlink';

  @override
  String get contactPickMemberTitle => 'Link to a member';

  @override
  String get contactPickMemberEmpty => 'No member of your groups to link.';

  @override
  String get contactLinkedSaved => 'Close one linked.';

  @override
  String get contactUnlinkedSaved => 'Link removed.';

  @override
  String get contactSharedTitle => 'In your groups, next 7 days';

  @override
  String get contactSharedEmpty => 'Nothing shared in the next 7 days.';

  @override
  String get calendarNameFollowsProfile =>
      'Their name follows their Agora profile.';

  @override
  String get memberAddContact => 'Add to my close ones';

  @override
  String get memberOpenContact => 'Open their close-one page';

  @override
  String get memberIsContact => 'in your close ones';

  @override
  String get errorNotCoMember =>
      'This person no longer shares a group with you.';

  @override
  String get errorContactAlreadyLinked =>
      'This person is already linked to another of your close ones.';

  @override
  String contactImportedName(String name) {
    return '$name\'s schedule';
  }

  @override
  String get contactUpcomingTitle => 'Next 30 days';

  @override
  String get contactNothingUpcoming => 'Nothing noted for the next 30 days.';

  @override
  String get contactAddEventButton => 'Add';

  @override
  String get contactEditTooltip => 'Edit close one';

  @override
  String get repeatDaysLabel => 'On';

  @override
  String get repeatIntervalLabel => 'Every';

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndLabel => 'Repeat ends';

  @override
  String get repeatEndNever => 'Never';

  @override
  String repeatEndOn(String date) {
    return 'On $date';
  }

  @override
  String get repeatEndClearTooltip => 'No end';

  @override
  String get meSettingsTitle => 'Settings';

  @override
  String get meConnectionsTitle => 'Connections';

  @override
  String get meAccountTitle => 'Account';

  @override
  String get editNameTooltip => 'Change your name';

  @override
  String timezoneMatchesDevice(String zone) {
    return '$zone, this device\'s';
  }

  @override
  String get calendarsTileSubtitle => 'Create, import, colours and sharing';

  @override
  String get assistantConnectTitle => 'Connect an assistant';

  @override
  String get viewThreeDays => '3 days';

  @override
  String get viewMenuTooltip => 'Change view';

  @override
  String get shownCalendarsTooltip => 'Shown calendars';

  @override
  String get shownCalendarsTitle => 'Show in my agenda';

  @override
  String get shownCalendarsHint =>
      'Hiding a calendar changes nothing for your groups.';

  @override
  String get eventEditButton => 'Edit';

  @override
  String get dayEmpty => 'Nothing on that day.';

  @override
  String groupMyShareChip(String level) {
    return 'I share: $level';
  }

  @override
  String groupNextEvent(String title, String when) {
    return 'Next: $title, $when';
  }

  @override
  String get shareInviteButton => 'Share';

  @override
  String inviteShareLink(String group, String link) {
    return 'Join “$group” on Agora: $link';
  }

  @override
  String inviteShareCode(String group, String code) {
    return 'Join “$group” on Agora with the code $code';
  }

  @override
  String get pasteTooltip => 'Paste';

  @override
  String get shareShortDetails => 'Everything';

  @override
  String get shareShortBusy => 'Busy';

  @override
  String get shareShortNothing => 'Nothing';

  @override
  String get errorInvalidProfileLink => 'This profile link is no longer valid.';

  @override
  String get errorOwnProfileLink =>
      'This is your own profile: share this link with someone else.';

  @override
  String get errorTooManyProfileLinks =>
      'You already have 20 profile links: delete one before creating another.';

  @override
  String get errorProfileTooLarge =>
      'This agenda has too many upcoming events to be copied at once.';

  @override
  String get errorContactNotNative =>
      'This person is already one of your close ones, with an imported calendar: their events cannot be copied into it.';

  @override
  String get profileLinksTitle => 'Share my profile';

  @override
  String get profileLinksTileSubtitle =>
      'A link or QR code so people can copy my events';

  @override
  String get profileLinksIntro =>
      'Whoever opens your link or scans the QR code creates a close one with a copy of your upcoming events, at the level of detail you choose. This copy does not update, and the link never gives access to your live agenda.';

  @override
  String get profileLinksEmpty => 'No links yet.';

  @override
  String get profileLinkNew => 'New link';

  @override
  String get profileLinkLabelField => 'For whom?';

  @override
  String get profileLinkLabelHint => 'For example: Marie';

  @override
  String get profileLinkLabelRequired => 'Give this link a name.';

  @override
  String get profileLinkLevelQuestion => 'What will this person see?';

  @override
  String get profileLinkLevelHint =>
      'Calendars and events you hid or set to “busy” stay capped.';

  @override
  String get profileLinkCalendarsQuestion => 'Which calendars?';

  @override
  String get profileLinkCalendarsHint =>
      'A calendar you add later will not be shared by this link.';

  @override
  String get profileLinkCalendarsRequired => 'Pick at least one calendar.';

  @override
  String get profileLinkAllCalendars => 'All your calendars';

  @override
  String get profileLinkNoCalendarLeft => 'No calendar shared anymore';

  @override
  String profileLinkCalendarsLine(String names) {
    return 'Calendars: $names';
  }

  @override
  String get profileLinkCreateButton => 'Create link';

  @override
  String get profileLinkSeesDetails => 'Sees titles and places';

  @override
  String get profileLinkSeesBusy => 'Sees only “busy”';

  @override
  String get profileLinkQrLabel => 'QR code of this profile link';

  @override
  String get profileLinkNoWebAddress =>
      'This build has no web address: the link is not available.';

  @override
  String profileLinkShareText(String link) {
    return 'Find my agenda on Agora: $link';
  }

  @override
  String get profileLinkRevoke => 'Delete this link';

  @override
  String get profileLinkRevokeHint =>
      'What has already been copied stays with the people concerned.';

  @override
  String get profileLinkRevoked => 'Link deleted.';

  @override
  String get openProfileTitle => 'Profile link';

  @override
  String openProfileQuestion(String name) {
    return 'Create a close one for $name?';
  }

  @override
  String openProfileBody(String name) {
    return 'A copy of $name\'s upcoming events will be added to your close ones, at the level of detail they chose. It does not update: open the link again to refresh it.';
  }

  @override
  String get openProfileConfirm => 'Create close one';

  @override
  String openProfileDone(String name) {
    return '$name is now in your close ones.';
  }

  @override
  String get widgetEmptyDay => 'Nothing planned';

  @override
  String get widgetStale => 'Open Agora to refresh';

  @override
  String get widgetAllDay => 'All day';
}
