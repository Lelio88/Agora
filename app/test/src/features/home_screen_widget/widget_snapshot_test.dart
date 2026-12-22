import 'package:agora/src/features/calendar/domain/agenda_item.dart';
import 'package:agora/src/features/calendar/domain/event_response.dart';
import 'package:agora/src/features/calendar/domain/user_calendar.dart';
import 'package:agora/src/features/home_screen_widget/domain/widget_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

const _texts = WidgetTexts(
  empty: 'Rien de prévu',
  stale: 'Ouvre Agora pour actualiser',
  allDay: 'Journée',
);

const _calendars = [
  UserCalendar(
    id: 'perso',
    name: 'Perso',
    kind: CalendarKind.native,
    colorHex: '#FF0000',
  ),
  UserCalendar(
    id: 'masque',
    name: 'Masqué',
    kind: CalendarKind.native,
    hidden: true,
  ),
  UserCalendar(
    id: 'proche',
    name: 'Marie',
    kind: CalendarKind.native,
    isContact: true,
  ),
];

AgendaItem _item(
  String title,
  DateTime start,
  DateTime end, {
  String calendarId = 'perso',
  bool isAllDay = false,
  ResponseStatus? response,
}) => AgendaItem(
  eventId: title,
  calendarId: calendarId,
  title: title,
  start: start,
  end: end,
  isAllDay: isAllDay,
  timezone: 'Europe/Paris',
  myResponse: response,
);

void main() {
  setUpAll(() => initializeDateFormatting('fr'));

  final now = DateTime(2026, 12, 22, 15);

  Map<String, Object?> build(List<AgendaItem> items) => buildWidgetSnapshot(
    items: items,
    calendars: _calendars,
    now: now,
    locale: 'fr',
    texts: _texts,
  );

  Map<String, Object?> day(Map<String, Object?> snapshot, String date) =>
      (snapshot['days']! as Map<String, Object?>)[date]!
          as Map<String, Object?>;

  List<Map<String, Object?>> events(List<AgendaItem> items, String date) =>
      (day(build(items), date)['events']! as List<Object?>)
          .cast<Map<String, Object?>>();

  test('covers the month grid of this month and of the next one', () {
    final range = widgetRange(now);

    // Lundi 30 novembre → 6 semaines à partir du lundi 28 décembre.
    expect(range.first, DateTime(2026, 11, 30));
    expect(range.end, DateTime(2027, 2, 8));
    final days = build(const [])['days']! as Map<String, Object?>;
    expect(days.keys.first, '2026-11-30');
    expect(days.keys.last, '2027-02-07');
    expect(days, hasLength(70));
  });

  test('labels each day in the app language', () {
    final today = day(build(const []), '2026-12-22');

    expect(today['label'], 'Mar. 22 déc.');
    expect(today['month'], 'Décembre 2026');
    expect(today['events'], isEmpty);
    expect(build(const [])['weekdays'], ['L', 'M', 'M', 'J', 'V', 'S', 'D']);
  });

  test('lists an event with its time, colour and end', () {
    final end = DateTime(2026, 12, 22, 17);

    final event = events([
      _item('Dentiste', DateTime(2026, 12, 22, 16), end),
    ], '2026-12-22').single;

    expect(event, {
      'title': 'Dentiste',
      'time': '16:00',
      'color': '#FF0000',
      'end': end.millisecondsSinceEpoch,
      'declined': false,
    });
  });

  test('leaves out hidden calendars', () {
    final found = events([
      _item(
        'Secret',
        DateTime(2026, 12, 22, 9),
        DateTime(2026, 12, 22, 10),
        calendarId: 'masque',
      ),
    ], '2026-12-22');

    expect(found, isEmpty);
  });

  test('names the person on an event of a contact calendar', () {
    final event = events([
      _item(
        'Repos',
        DateTime(2026, 12, 22, 9),
        DateTime(2026, 12, 22, 10),
        calendarId: 'proche',
      ),
    ], '2026-12-22').single;

    expect(event['title'], 'Marie · Repos');
    expect(event['color'], defaultWidgetColor);
  });

  test('spreads an event over every day it covers', () {
    final items = [
      _item('Train', DateTime(2026, 12, 22, 22), DateTime(2026, 12, 24, 7)),
    ];

    expect(events(items, '2026-12-22').single['time'], '22:00');
    expect(events(items, '2026-12-23').single['time'], 'Journée');
    expect(events(items, '2026-12-24').single['time'], '→ 07:00');
    expect(events(items, '2026-12-25'), isEmpty);
  });

  test('shows an all-day event on its calendar date only', () {
    final items = [
      _item(
        'Noël',
        DateTime.utc(2026, 12, 25),
        DateTime.utc(2026, 12, 26),
        isAllDay: true,
      ),
    ];

    expect(events(items, '2026-12-25').single['time'], 'Journée');
    expect(events(items, '2026-12-24'), isEmpty);
    expect(events(items, '2026-12-26'), isEmpty);
  });

  test('puts all-day events first, then by start', () {
    final found = events([
      _item('Soir', DateTime(2026, 12, 22, 20), DateTime(2026, 12, 22, 21)),
      _item('Matin', DateTime(2026, 12, 22, 8), DateTime(2026, 12, 22, 9)),
      _item(
        'Congé',
        DateTime.utc(2026, 12, 22),
        DateTime.utc(2026, 12, 23),
        isAllDay: true,
      ),
    ], '2026-12-22');

    expect(found.map((e) => e['title']), ['Congé', 'Matin', 'Soir']);
  });

  test('marks a declined group event', () {
    final event = events([
      _item(
        'Réunion',
        DateTime(2026, 12, 22, 18),
        DateTime(2026, 12, 22, 19),
        response: ResponseStatus.no,
      ),
    ], '2026-12-22').single;

    expect(event['declined'], isTrue);
  });
}
