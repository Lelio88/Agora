/// La copie de l'agenda que lit le widget d'écran d'accueil (Android).
///
/// Choix non évident : tout se calcule ici (jours, heures, libellés, langue,
/// fuseau de l'appareil). Le code Kotlin ne fait que choisir le jour courant
/// et dessiner ; il ne connaît ni les séries, ni les fuseaux, ni les textes.
///
/// Invariants : un agenda masqué dans l'app n'y entre jamais ; chaque jour de
/// [widgetRange] est présent, même vide, si bien qu'un jour absent veut dire
/// « copie périmée ». Les noms de champs sont lus par `AgoraWidgetProvider.kt`.
///
/// ```dart
/// final json = jsonEncode(buildWidgetSnapshot(items: ..., calendars: ...,
///     now: DateTime.now(), locale: 'fr', texts: ...));
/// ```
library;

import 'package:agora/src/features/calendar/domain/agenda_item.dart';
import 'package:agora/src/features/calendar/domain/event_response.dart';
import 'package:agora/src/features/calendar/domain/user_calendar.dart';
import 'package:intl/intl.dart';

/// Couleur d'un agenda sans couleur : celle de base de l'app.
const defaultWidgetColor = '#3F51B5';

/// Au-delà, aucune taille de widget ne les montrerait.
const _eventsPerDay = 12;

/// Six semaines : la grille d'une vue mois.
const _gridDays = 42;

/// Les textes de la copie, dans la langue de l'app.
final class WidgetTexts {
  const WidgetTexts({
    required this.empty,
    required this.stale,
    required this.allDay,
  });

  final String empty;
  final String stale;
  final String allDay;
}

/// Les jours locaux [first, end[ couverts : la grille du mois de [now] et
/// celle du mois suivant, pour que le widget passe le mois sans l'app.
({DateTime first, DateTime end}) widgetRange(DateTime now) {
  DateTime gridStart(int month) {
    final first = DateTime(now.year, month);
    return DateTime(first.year, first.month, 2 - first.weekday);
  }

  final next = gridStart(now.month + 1);
  return (
    first: gridStart(now.month),
    end: DateTime(next.year, next.month, next.day + _gridDays),
  );
}

Map<String, Object?> buildWidgetSnapshot({
  required List<AgendaItem> items,
  required List<UserCalendar> calendars,
  required DateTime now,
  required String locale,
  required WidgetTexts texts,
}) {
  final byId = {for (final calendar in calendars) calendar.id: calendar};
  final shown = [
    for (final item in items)
      if (!(byId[item.calendarId]?.hidden ?? false)) item,
  ];
  final range = widgetRange(now);
  final dayLabel = DateFormat('E d MMM', locale);
  final monthLabel = DateFormat.yMMMM(locale);
  final days = <String, Object?>{};
  for (
    var day = range.first;
    day.isBefore(range.end);
    day = DateTime(day.year, day.month, day.day + 1)
  ) {
    days[DateFormat('yyyy-MM-dd', 'en_US').format(day)] = {
      'label': toBeginningOfSentenceCase(dayLabel.format(day), locale),
      'month': toBeginningOfSentenceCase(monthLabel.format(day), locale),
      'events': _eventsOf(day, shown, byId, locale, texts),
    };
  }
  // Le 5 janvier 2026 est un lundi.
  final narrow = DateFormat('EEEEE', locale);
  return {
    'empty': texts.empty,
    'stale': texts.stale,
    'weekdays': [
      for (var i = 0; i < 7; i++) narrow.format(DateTime(2026, 1, 5 + i)),
    ],
    'days': days,
  };
}

List<Map<String, Object?>> _eventsOf(
  DateTime day,
  List<AgendaItem> items,
  Map<String, UserCalendar> calendars,
  String locale,
  WidgetTexts texts,
) {
  final next = DateTime(day.year, day.month, day.day + 1);
  final time = DateFormat.Hm(locale);
  final ofDay = <({bool wholeDay, DateTime start, Map<String, Object?> json})>[];
  for (final item in items) {
    final start = item.localStart;
    final end = item.localEnd;
    if (!start.isBefore(next)) continue;
    if (!end.isAfter(day) && start.isBefore(day)) continue;
    final startsBefore = start.isBefore(day);
    final endsAfter = end.isAfter(next);
    final wholeDay = item.isAllDay || (startsBefore && endsAfter);
    final calendar = calendars[item.calendarId];
    ofDay.add((
      wholeDay: wholeDay,
      start: start,
      json: {
        // Sans le nom, le repos d'un proche passerait pour le sien.
        'title': calendar != null && calendar.isContact
            ? '${calendar.name} · ${item.title}'
            : item.title,
        'time': wholeDay
            ? texts.allDay
            : startsBefore
            ? '→ ${time.format(end)}'
            : time.format(start),
        'color': calendar?.colorHex ?? defaultWidgetColor,
        'end': (endsAfter ? next : end).millisecondsSinceEpoch,
        'declined': item.myResponse == ResponseStatus.no,
      },
    ));
  }
  ofDay.sort((a, b) {
    if (a.wholeDay != b.wholeDay) return a.wholeDay ? -1 : 1;
    return a.start.compareTo(b.start);
  });
  return [for (final event in ofDay.take(_eventsPerDay)) event.json];
}
