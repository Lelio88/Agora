/// Tient à jour la copie de l'agenda que lit le widget d'écran d'accueil.
///
/// Choix non évidents :
/// - la copie s'écrit depuis l'app ouverte, jamais en tâche de fond : le
///   widget n'a ni session ni accès au serveur, et aucun jeton ne se
///   rafraîchit à deux endroits ;
/// - [widgetPublicationProvider] suit l'agenda, les agendas masqués, la
///   langue et le compte ; l'app l'invalide aussi à son retour au premier
///   plan (un widget vient peut-être d'être posé).
///
/// Invariants : sans compte ou sans widget posé, la copie est effacée et rien
/// n'est lu ; une lecture dépassée (compte changé pendant qu'elle volait)
/// n'écrit rien. Une lecture en échec (hors ligne) laisse la copie précédente.
library;

import 'dart:convert';
import 'dart:ui';

import 'package:agora/src/features/auth/application/auth_providers.dart';
import 'package:agora/src/features/calendar/application/agenda_providers.dart';
import 'package:agora/src/features/calendar/application/calendars_providers.dart';
import 'package:agora/src/features/home_screen_widget/domain/widget_snapshot.dart';
import 'package:agora/src/features/home_screen_widget/domain/widget_store.dart';
import 'package:agora/src/features/profile/application/profile_providers.dart';
import 'package:agora/src/localization/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final widgetStoreProvider = Provider<WidgetStore>(
  (ref) => throw UnimplementedError(
    'widgetStoreProvider must be overridden at the composition root.',
  ),
);

final widgetClockProvider = Provider<DateTime Function()>(
  (ref) => DateTime.now,
);

/// La plage d'agenda que demande la copie faite à l'instant [now].
AgendaRange widgetAgendaRange(DateTime now) {
  final range = widgetRange(now);
  return AgendaRange(from: range.first.toUtc(), to: range.end.toUtc());
}

final widgetPublicationProvider = FutureProvider<void>((ref) async {
  // Riverpod n'annule pas un calcul remplacé : il finit, et écrirait après
  // l'effacement d'une déconnexion.
  var outdated = false;
  ref.onDispose(() => outdated = true);
  final store = ref.watch(widgetStoreProvider);
  final clock = ref.watch(widgetClockProvider);
  final userId = await ref.watch(currentUserIdProvider.future);
  if (userId == null || !await store.hasWidget()) return store.clear();

  final now = clock();
  final profile = await ref.watch(currentProfileProvider.future);
  final calendars = await ref.watch(calendarsProvider.future);
  final items = await ref.watch(
    agendaProvider(widgetAgendaRange(now)).future,
  );
  // La langue de l'app : le profil, sinon l'appareil, sinon le français.
  final device = PlatformDispatcher.instance.locale.languageCode;
  final language = profile?.language.name ?? (device == 'en' ? 'en' : 'fr');
  final l10n = lookupAppLocalizations(Locale(language));
  if (outdated) return;
  await store.write(
    jsonEncode(
      buildWidgetSnapshot(
        items: items,
        calendars: calendars,
        now: now,
        locale: language,
        texts: WidgetTexts(
          empty: l10n.widgetEmptyDay,
          stale: l10n.widgetStale,
          allDay: l10n.widgetAllDay,
        ),
      ),
    ),
  );
});
