import 'dart:async';

import 'package:agora/src/exceptions/app_exception.dart';
import 'package:agora/src/features/calendar/domain/agenda_item.dart';
import 'package:agora/src/features/calendar/domain/calendar_repository.dart';
import 'package:agora/src/features/calendar/domain/event_draft.dart';
import 'package:agora/src/features/calendar/domain/event_response.dart';
import 'package:agora/src/features/calendar/domain/event_visibility.dart';
import 'package:agora/src/features/calendar/domain/similar_events.dart';

import 'fakes.dart';

/// Faux [CalendarRepository] en mémoire. Il imite le serveur au plus près
/// de ce que l'app observe : une série créée apparaît par ses occurrences
/// hebdomadaires (dépliage minimal, 8 semaines), une occurrence modifiée
/// remplace la sienne, une occurrence supprimée disparaît. Modifier toute
/// la série la décale d'autant que l'occurrence touchée ; un nouvel horaire
/// efface ses occurrences modifiées, comme le serveur. Les réponses aux rdv
/// de groupe se posent par instance ; ma réponse revient avec l'agenda. Les
/// rdv semblables suivent la règle de `similar_event_ids`.
class FakeCalendarRepository implements CalendarRepository {
  static const calendarId = 'cal-1';

  final _items = <String, AgendaItem>{};
  final _changes = StreamController<int>.broadcast();
  final calls = <String>[];

  /// Qui a proposé chaque rdv ; ceux créés ici le sont par l'utilisateur.
  final creators = <String, String>{};

  /// Réponses par instance, puis par membre.
  final responses = <ResponseKey, Map<String, ResponseStatus>>{};

  /// Les appels qui modifient quelque chose (sans les relectures de
  /// l'agenda, ni le compte des rdv semblables que lit l'éditeur).
  List<String> get writes => calls
      .where((c) => c != 'fetchAgenda' && c != 'countSimilarEvents')
      .toList(growable: false);
  AppException? nextError;

  /// Tant qu'il n'est pas complété, la lecture de l'agenda reste « en vol ».
  Completer<void>? gate;
  int _ticks = 0;
  int _nextId = 1;

  List<AgendaItem> get items =>
      _items.values.toList()..sort((a, b) => a.start.compareTo(b.start));

  void seed(AgendaItem item) => _items[item.instanceKey] = item;

  /// Faux temps réel : coupé, l'agenda ne doit compter que sur lui-même
  /// pour se rafraîchir après une action.
  bool realtimeEnabled = true;

  void _notify() {
    if (realtimeEnabled) _changes.add(++_ticks);
  }

  Future<void> _record(String call) async {
    calls.add(call);
    final error = nextError;
    if (error != null) {
      nextError = null;
      throw error;
    }
  }

  @override
  Future<List<AgendaItem>> fetchAgenda(DateTime from, DateTime to) async {
    await _record('fetchAgenda');
    await gate?.future;
    return items
        .where((i) => i.start.isBefore(to) && i.end.isAfter(from))
        .toList();
  }

  @override
  Stream<int> watchChanges() => _changes.stream;

  @override
  Future<void> createEvent(EventDraft draft) async {
    await _record('createEvent');
    final id = 'evt-${_nextId++}';
    creators[id] = FakeAuthRepository.userId;
    if (draft.recurrence == null) {
      seed(_item(id, draft, draft.start, draft.end));
    } else {
      for (var week = 0; week < 8; week++) {
        final start = draft.start.add(Duration(days: 7 * week));
        final end = draft.end.add(Duration(days: 7 * week));
        seed(_item(id, draft, start, end, seriesId: id, originalStart: start));
      }
    }
    _notify();
  }

  @override
  Future<void> updateEvent(String eventId, EventDraft draft) async {
    await _record('updateEvent');
    final existing = _items.values.where((i) => i.eventId == eventId).toList();
    for (final item in existing) {
      _items.remove(item.instanceKey);
      final shift = item.start.difference(existing.first.start);
      seed(
        _item(
          eventId,
          draft,
          draft.start.add(shift),
          draft.end.add(shift),
          seriesId: item.seriesId,
          originalStart: item.originalStart == null
              ? null
              : draft.start.add(shift),
        ),
      );
    }
    _notify();
  }

  /// Dernier appel à [updateSeries], pour les tests du service.
  ({
    String seriesId,
    DateTime occurrenceStart,
    EventDraft draft,
    bool followWeekdays,
  })?
  lastSeriesUpdate;

  @override
  Future<void> updateSeries({
    required String seriesId,
    required DateTime occurrenceStart,
    required EventDraft draft,
    required bool followWeekdays,
  }) async {
    await _record('updateSeries');
    lastSeriesUpdate = (
      seriesId: seriesId,
      occurrenceStart: occurrenceStart,
      draft: draft,
      followWeekdays: followWeekdays,
    );
    final shift = draft.start.difference(occurrenceStart);
    final duration = draft.end.difference(draft.start);
    final instances = _items.values
        .where((i) => i.seriesId == seriesId)
        .toList();
    final firstLength = instances
        .where((i) => i.kind == InstanceKind.seriesOccurrence)
        .map((i) => i.end.difference(i.start))
        .firstOrNull;
    final scheduleChanged = shift != Duration.zero || duration != firstLength;
    for (final item in instances) {
      _items.remove(item.instanceKey);
      if (item.kind == InstanceKind.modifiedOccurrence) {
        if (!scheduleChanged) {
          seed(_copy(item, calendarId: draft.calendarId));
        }
        continue;
      }
      final start = item.start.add(shift);
      seed(
        _item(
          seriesId,
          draft,
          start,
          start.add(duration),
          seriesId: seriesId,
          originalStart: start,
        ),
      );
    }
    _notify();
  }

  @override
  Future<void> updateOccurrence({
    required String seriesId,
    required DateTime originalStart,
    required EventDraft draft,
  }) async {
    await _record('updateOccurrence');
    _items.removeWhere(
      (_, i) => i.seriesId == seriesId && i.originalStart == originalStart,
    );
    seed(
      _item(
        'evt-${_nextId++}',
        draft,
        draft.start,
        draft.end,
        seriesId: seriesId,
        originalStart: originalStart,
      ),
    );
    _notify();
  }

  /// Comme `similar_event_ids` : rdv ponctuels du même agenda, de même
  /// titre, au même jour de la semaine et à la même heure (UTC ici : les
  /// tests ne traversent pas de changement d'heure), à partir de [eventId].
  List<AgendaItem> _similarTo(String eventId) {
    final ref = _items.values
        .where((i) => i.eventId == eventId && i.kind == InstanceKind.single)
        .firstOrNull;
    if (ref == null) return const [];
    final slot = ref.start.toUtc();
    return _items.values.where((i) {
      final start = i.start.toUtc();
      return i.eventId != eventId &&
          i.kind == InstanceKind.single &&
          i.calendarId == ref.calendarId &&
          i.title == ref.title &&
          i.isAllDay == ref.isAllDay &&
          !start.isBefore(slot) &&
          start.weekday == slot.weekday &&
          start.hour == slot.hour &&
          start.minute == slot.minute;
    }).toList();
  }

  @override
  Future<int> countSimilarEvents(String eventId) async {
    await _record('countSimilarEvents');
    return _similarTo(eventId).length;
  }

  @override
  Future<void> updateSimilarEvents(
    String eventId,
    EventDraft draft,
    Set<SimilarField> fields,
  ) async {
    await _record('updateSimilarEvents');
    for (final item in _similarTo(eventId)) {
      seed(
        _copy(
          item,
          calendarId: fields.contains(SimilarField.calendar)
              ? draft.calendarId
              : null,
          title: fields.contains(SimilarField.title) ? draft.title : null,
          location: fields.contains(SimilarField.location)
              ? () => draft.location
              : null,
          description: fields.contains(SimilarField.description)
              ? () => draft.description
              : null,
          visibility: fields.contains(SimilarField.visibility)
              ? () => draft.visibility
              : null,
        ),
      );
    }
    _notify();
  }

  @override
  Future<void> deleteEvent(String eventId) async {
    await _record('deleteEvent');
    _items.removeWhere((_, i) => i.eventId == eventId || i.seriesId == eventId);
    _notify();
  }

  @override
  Future<void> deleteOccurrence({
    required String seriesId,
    required DateTime originalStart,
  }) async {
    await _record('deleteOccurrence');
    _items.removeWhere(
      (_, i) => i.seriesId == seriesId && i.originalStart == originalStart,
    );
    _notify();
  }

  AgendaItem _item(
    String id,
    EventDraft draft,
    DateTime start,
    DateTime end, {
    String? seriesId,
    DateTime? originalStart,
  }) => AgendaItem(
    eventId: id,
    seriesId: seriesId,
    originalStart: originalStart,
    calendarId: draft.calendarId,
    title: draft.title,
    location: draft.location,
    description: draft.description,
    start: start,
    end: end,
    isAllDay: draft.isAllDay,
    timezone: draft.timezone,
    rrule: draft.rrule,
    visibility: draft.visibility,
  );

  /// Comme le serveur, ne touche que la ligne visée : une série depuis
  /// l'une de ses occurrences, pas ses occurrences modifiées.
  @override
  Future<void> setEventVisibility(
    String eventId,
    EventVisibility? visibility,
  ) async {
    await _record('setEventVisibility');
    final targets = _items.values.where((i) => i.eventId == eventId).toList();
    if (targets.isEmpty) throw const EventNotFoundException();
    for (final item in targets) {
      seed(_copy(item, visibility: () => visibility));
    }
    _notify();
  }

  /// Comme `fetchInstance` du dépôt Supabase : l'instance d'une série est
  /// celle qui commence à [start].
  @override
  Future<GroupEventInstance?> fetchInstance(
    String eventId, {
    DateTime? start,
  }) async {
    await _record('fetchInstance');
    final candidates = _items.values.where((i) => i.eventId == eventId);
    final item =
        candidates.where((i) {
          if (i.kind != InstanceKind.seriesOccurrence || start == null) {
            return true;
          }
          return i.start.isAtSameMomentAs(start);
        }).firstOrNull ??
        candidates.firstOrNull;
    if (item == null) return null;
    return (item: item, createdBy: creators[eventId]);
  }

  @override
  Future<List<EventResponse>> fetchResponses(ResponseKey key) async {
    await _record('fetchResponses');
    return [
      for (final MapEntry(key: userId, value: status)
          in (responses[key] ?? const {}).entries)
        EventResponse(userId: userId, status: status),
    ];
  }

  /// Comme `respond_to_event` : l'instance doit exister ; ma réponse revient
  /// ensuite avec l'agenda.
  @override
  Future<void> respond(ResponseKey key, ResponseStatus? status) async {
    await _record('respond');
    final targets = _items.values
        .where((i) => i.responseKey == key)
        .toList(growable: false);
    if (targets.isEmpty) throw const EventNotFoundException();
    final forKey = responses.putIfAbsent(key, () => {});
    if (status == null) {
      forKey.remove(FakeAuthRepository.userId);
    } else {
      forKey[FakeAuthRepository.userId] = status;
    }
    for (final item in targets) {
      seed(_copy(item, myResponse: () => status));
    }
    _notify();
  }

  /// [location], [description], [visibility] et [myResponse] sont des
  /// fonctions pour distinguer « inchangé » (absent) de « aucun » (`null`).
  AgendaItem _copy(
    AgendaItem item, {
    String? calendarId,
    String? title,
    String? Function()? location,
    String? Function()? description,
    EventVisibility? Function()? visibility,
    ResponseStatus? Function()? myResponse,
  }) => AgendaItem(
    eventId: item.eventId,
    seriesId: item.seriesId,
    originalStart: item.originalStart,
    calendarId: calendarId ?? item.calendarId,
    title: title ?? item.title,
    location: location == null ? item.location : location(),
    description: description == null ? item.description : description(),
    start: item.start,
    end: item.end,
    isAllDay: item.isAllDay,
    timezone: item.timezone,
    rrule: item.rrule,
    visibility: visibility == null ? item.visibility : visibility(),
    myResponse: myResponse == null ? item.myResponse : myResponse(),
  );

  /// Ne pas attendre la fermeture : `close()` d'un flux broadcast n'aboutit
  /// qu'une fois tous les abonnés partis, ce qui dépend de l'ordre des
  /// teardowns et bloquerait le test 30 s.
  void dispose() {
    unawaited(_changes.close());
  }
}
