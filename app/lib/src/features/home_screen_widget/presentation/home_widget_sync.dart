/// Écoute [widgetPublicationProvider] tant que l'app vit, et le relance à
/// son retour au premier plan. Posé autour de l'app dans `main.dart` : les
/// tests d'écrans n'ont ainsi pas de widget d'accueil à simuler.
library;

import 'package:agora/src/features/calendar/application/agenda_providers.dart';
import 'package:agora/src/features/home_screen_widget/application/widget_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeWidgetSync extends ConsumerStatefulWidget {
  const HomeWidgetSync({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<HomeWidgetSync> createState() => _HomeWidgetSyncState();
}

class _HomeWidgetSyncState extends ConsumerState<HomeWidgetSync> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  void _refresh() {
    final now = ref.read(widgetClockProvider)();
    ref
      ..invalidate(agendaProvider(widgetAgendaRange(now)))
      ..invalidate(widgetPublicationProvider);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(widgetPublicationProvider, (_, _) {});
    return widget.child;
  }
}
