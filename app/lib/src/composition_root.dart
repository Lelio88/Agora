/// Composition root : le **seul** fichier (avec `main.dart`) autorisé à
/// importer les couches `data/`.
///
/// Chaque feature déclare dans son `application/` un `*RepositoryProvider`
/// qui lève `UnimplementedError`, et l'implémentation concrète est branchée
/// ici. `composition_root_test.dart` lit chaque provider sous
/// [prodOverrides] : un branchement oublié le fait échouer.
///
/// Le client Supabase est passé en paramètre plutôt que lu dans
/// `Supabase.instance` : le test peut ainsi construire un client sans
/// initialiser le plugin ni toucher au réseau.
///
/// Après toute modification de cette liste, faire un hot **restart** (`R`) :
/// un hot reload ne réévalue pas les overrides.
library;

import 'package:agora/src/device/audioplayers_intro_sound.dart';
import 'package:agora/src/device/device_timezone.dart';
import 'package:agora/src/device/intro_sound.dart';
import 'package:agora/src/device/link_opener.dart';
import 'package:agora/src/device/platform_device_timezone.dart';
import 'package:agora/src/device/share_plus_sharer.dart';
import 'package:agora/src/device/sharer.dart';
import 'package:agora/src/device/url_launcher_link_opener.dart';
import 'package:agora/src/features/assistant/application/assistant_providers.dart';
import 'package:agora/src/features/assistant/data/supabase_assistant_repository.dart';
import 'package:agora/src/features/auth/application/auth_providers.dart';
import 'package:agora/src/features/auth/data/supabase_auth_repository.dart';
import 'package:agora/src/features/calendar/application/agenda_providers.dart';
import 'package:agora/src/features/calendar/application/calendars_providers.dart';
import 'package:agora/src/features/calendar/application/event_link_providers.dart';
import 'package:agora/src/features/calendar/data/supabase_calendar_repository.dart';
import 'package:agora/src/features/calendar/data/supabase_calendars_repository.dart';
import 'package:agora/src/features/directions/application/directions_providers.dart';
import 'package:agora/src/features/directions/data/ign_address_search.dart';
import 'package:agora/src/features/directions/data/ign_route_times.dart';
import 'package:agora/src/features/directions/data/supabase_travel_repository.dart';
import 'package:agora/src/features/discord/application/discord_providers.dart';
import 'package:agora/src/features/discord/data/supabase_discord_repository.dart';
import 'package:agora/src/features/groups/application/groups_providers.dart';
import 'package:agora/src/features/groups/application/twin_providers.dart';
import 'package:agora/src/features/groups/data/supabase_groups_repository.dart';
import 'package:agora/src/features/home_screen_widget/application/widget_providers.dart';
import 'package:agora/src/features/home_screen_widget/data/home_widget_store.dart';
import 'package:agora/src/features/profile/application/profile_providers.dart';
import 'package:agora/src/features/profile/data/supabase_profile_repository.dart';
import 'package:agora/src/features/profile_link/application/profile_link_providers.dart';
import 'package:agora/src/features/profile_link/data/supabase_profile_link_repository.dart';
import 'package:agora/src/routing/auth_redirect.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

List<Override> prodOverrides(SupabaseClient client) => [
  authRepositoryProvider.overrideWith(
    (ref) => SupabaseAuthRepository(
      client,
      // Où la connexion doit ramener : voir `oauth_callback.dart`.
      resume: () => pendingLinkLocation(
        invite: ref.read(pendingInviteProvider).code,
        twin: ref.read(pendingTwinProvider).location,
        event: ref.read(pendingEventLinkProvider).location,
        profile: ref.read(pendingProfileLinkProvider).code,
      ),
    ),
  ),
  profileRepositoryProvider.overrideWith(
    (ref) => SupabaseProfileRepository(client),
  ),
  calendarRepositoryProvider.overrideWith(
    (ref) => SupabaseCalendarRepository(client),
  ),
  calendarsRepositoryProvider.overrideWith(
    (ref) => SupabaseCalendarsRepository(client),
  ),
  groupsRepositoryProvider.overrideWith(
    (ref) => SupabaseGroupsRepository(client),
  ),
  profileLinkRepositoryProvider.overrideWith(
    (ref) => SupabaseProfileLinkRepository(client),
  ),
  discordRepositoryProvider.overrideWith(
    (ref) => SupabaseDiscordRepository(client),
  ),
  assistantRepositoryProvider.overrideWith(
    (ref) => SupabaseAssistantRepository(client),
  ),
  travelRepositoryProvider.overrideWith(
    (ref) => SupabaseTravelRepository(client),
  ),
  addressSearchProvider.overrideWith((ref) {
    final ign = http.Client();
    ref.onDispose(ign.close);
    return IgnAddressSearch(ign);
  }),
  routeTimesProvider.overrideWith((ref) {
    final ign = http.Client();
    ref.onDispose(ign.close);
    return IgnRouteTimes(ign);
  }),
  deviceTimezoneProvider.overrideWith((ref) => const PlatformDeviceTimezone()),
  linkOpenerProvider.overrideWith((ref) => const UrlLauncherLinkOpener()),
  sharerProvider.overrideWith((ref) => const SharePlusSharer()),
  introSoundProvider.overrideWith((ref) => AudioPlayersIntroSound()),
  widgetStoreProvider.overrideWith(
    (ref) => !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? const HomeWidgetStore()
        : const NoWidgetStore(),
  ),
];
