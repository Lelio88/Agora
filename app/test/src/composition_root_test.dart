import 'package:agora/src/composition_root.dart';
import 'package:agora/src/device/device_timezone.dart';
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
import 'package:agora/src/features/calendar/data/supabase_calendar_repository.dart';
import 'package:agora/src/features/calendar/data/supabase_calendars_repository.dart';
import 'package:agora/src/features/discord/application/discord_providers.dart';
import 'package:agora/src/features/directions/application/directions_providers.dart';
import 'package:agora/src/features/directions/data/ign_address_search.dart';
import 'package:agora/src/features/directions/data/ign_route_times.dart';
import 'package:agora/src/features/directions/data/supabase_travel_repository.dart';
import 'package:agora/src/features/discord/data/supabase_discord_repository.dart';
import 'package:agora/src/features/groups/application/groups_providers.dart';
import 'package:agora/src/features/groups/data/supabase_groups_repository.dart';
import 'package:agora/src/features/home_screen_widget/application/widget_providers.dart';
import 'package:agora/src/features/home_screen_widget/data/home_widget_store.dart';
import 'package:agora/src/features/profile/application/profile_providers.dart';
import 'package:agora/src/features/profile/data/supabase_profile_repository.dart';
import 'package:agora/src/features/profile_link/application/profile_link_providers.dart';
import 'package:agora/src/features/profile_link/data/supabase_profile_link_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('the composition root wires every repository', () {
    // Aucun appel réseau : construire un client ne contacte pas le serveur.
    final client = SupabaseClient('http://127.0.0.1:9', 'test-key');
    addTearDown(client.dispose);
    final container = ProviderContainer(overrides: prodOverrides(client));
    addTearDown(container.dispose);

    // Les tests se jouent comme sur Android.
    expect(container.read(widgetStoreProvider), isA<HomeWidgetStore>());
    expect(
      container.read(authRepositoryProvider),
      isA<SupabaseAuthRepository>(),
    );
    expect(
      container.read(profileRepositoryProvider),
      isA<SupabaseProfileRepository>(),
    );
    expect(
      container.read(deviceTimezoneProvider),
      isA<PlatformDeviceTimezone>(),
    );
    expect(container.read(linkOpenerProvider), isA<UrlLauncherLinkOpener>());
    expect(container.read(sharerProvider), isA<SharePlusSharer>());
    expect(
      container.read(calendarRepositoryProvider),
      isA<SupabaseCalendarRepository>(),
    );
    expect(
      container.read(calendarsRepositoryProvider),
      isA<SupabaseCalendarsRepository>(),
    );
    expect(
      container.read(groupsRepositoryProvider),
      isA<SupabaseGroupsRepository>(),
    );
    expect(
      container.read(profileLinkRepositoryProvider),
      isA<SupabaseProfileLinkRepository>(),
    );
    expect(
      container.read(discordRepositoryProvider),
      isA<SupabaseDiscordRepository>(),
    );
    expect(
      container.read(assistantRepositoryProvider),
      isA<SupabaseAssistantRepository>(),
    );
    expect(
      container.read(travelRepositoryProvider),
      isA<SupabaseTravelRepository>(),
    );
    expect(container.read(addressSearchProvider), isA<IgnAddressSearch>());
    expect(container.read(routeTimesProvider), isA<IgnRouteTimes>());
  });
}
