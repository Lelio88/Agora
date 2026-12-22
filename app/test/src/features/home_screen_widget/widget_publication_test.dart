import 'dart:async';
import 'dart:convert';

import 'package:agora/src/features/auth/application/auth_providers.dart';
import 'package:agora/src/features/auth/domain/app_user.dart';
import 'package:agora/src/features/calendar/application/agenda_providers.dart';
import 'package:agora/src/features/calendar/application/calendars_providers.dart';
import 'package:agora/src/features/calendar/domain/agenda_item.dart';
import 'package:agora/src/features/home_screen_widget/application/widget_providers.dart';
import 'package:agora/src/features/home_screen_widget/domain/widget_store.dart';
import 'package:agora/src/features/profile/application/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../helpers/fake_calendar_repository.dart';
import '../../../helpers/fake_calendars_repository.dart';
import '../../../helpers/fakes.dart';

class _FakeStore implements WidgetStore {
  bool installed = true;
  String? content;

  @override
  Future<bool> hasWidget() async => installed;

  @override
  Future<void> write(String snapshot) async => content = snapshot;

  @override
  Future<void> clear() async => content = null;
}

void main() {
  setUpAll(() => initializeDateFormatting('fr'));

  late _FakeStore store;
  late FakeAuthRepository auth;
  late FakeCalendarRepository agenda;
  late ProviderContainer container;

  ProviderContainer build({AppUser? user}) {
    auth = FakeAuthRepository(signedInAs: user);
    final calendars = FakeCalendarsRepository();
    final result = ProviderContainer(
      retry: (retryCount, error) => null,
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(FakeProfileRepository()),
        calendarRepositoryProvider.overrideWithValue(agenda),
        calendarsRepositoryProvider.overrideWithValue(calendars),
        widgetStoreProvider.overrideWithValue(store),
        widgetClockProvider.overrideWithValue(
          () => DateTime(2026, 12, 22, 15),
        ),
      ],
    );
    addTearDown(result.dispose);
    addTearDown(calendars.dispose);
    addTearDown(auth.dispose);
    return result;
  }

  setUp(() {
    store = _FakeStore();
    agenda = FakeCalendarRepository()
      ..seed(
        AgendaItem(
          eventId: 'evt-1',
          calendarId: FakeCalendarRepository.calendarId,
          title: 'Dentiste',
          start: DateTime(2026, 12, 22, 16),
          end: DateTime(2026, 12, 22, 17),
          isAllDay: false,
          timezone: 'Europe/Paris',
        ),
      );
    addTearDown(agenda.dispose);
  });

  const zoe = AppUser(id: FakeAuthRepository.userId, email: 'zoe@test.local');

  Future<void> publish() async {
    final sub = container.listen(widgetPublicationProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(Duration.zero);
    await container.read(widgetPublicationProvider.future);
  }

  test('writes the agenda when a widget is on the home screen', () async {
    container = build(user: zoe);

    await publish();

    final days = (jsonDecode(store.content!) as Map)['days'] as Map;
    expect(((days['2026-12-22'] as Map)['events'] as List), hasLength(1));
  });

  test('keeps no copy and reads nothing without a widget', () async {
    store
      ..installed = false
      ..content = 'ancienne copie';
    container = build(user: zoe);

    await publish();

    expect(store.content, isNull);
    expect(agenda.calls, isEmpty);
  });

  test('a read still in flight at sign-out writes nothing', () async {
    final gate = Completer<void>();
    agenda.gate = gate;
    container = build(user: zoe);
    final sub = container.listen(widgetPublicationProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(Duration.zero);

    await auth.signOut();
    await Future<void>.delayed(Duration.zero);
    gate.complete();
    await Future<void>.delayed(Duration.zero);

    expect(store.content, isNull);
  });

  test('erases the copy on sign-out', () async {
    container = build(user: zoe);
    await publish();

    await auth.signOut();
    await Future<void>.delayed(Duration.zero);
    await container.read(widgetPublicationProvider.future);

    expect(store.content, isNull);
  });
}
