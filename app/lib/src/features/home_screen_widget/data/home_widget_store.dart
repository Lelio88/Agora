/// [WidgetStore] sur le paquet `home_widget` : la copie est une préférence
/// Android que lit `AgoraWidgetProvider.kt`, exclue des sauvegardes
/// (`res/xml/backup_rules.xml`). [NoWidgetStore] sert partout ailleurs (web).
library;

import 'package:agora/src/exceptions/app_exception.dart';
import 'package:agora/src/features/home_screen_widget/domain/widget_store.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';

/// Lus aussi par le code Kotlin : les changer des deux côtés.
const _snapshotKey = 'agora_snapshot';
const _providerClass = 'app.agora.widget.AgoraWidgetProvider';

final class HomeWidgetStore implements WidgetStore {
  const HomeWidgetStore();

  @override
  Future<bool> hasWidget() => _guard(
    () async => (await HomeWidget.getInstalledWidgets()).isNotEmpty,
  );

  @override
  Future<void> write(String snapshot) => _save(snapshot);

  @override
  Future<void> clear() => _save(null);

  Future<void> _save(String? snapshot) => _guard(() async {
    await HomeWidget.saveWidgetData<String>(_snapshotKey, snapshot);
    await HomeWidget.updateWidget(qualifiedAndroidName: _providerClass);
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on PlatformException {
      throw const UnknownException();
    } on MissingPluginException {
      throw const UnknownException();
    }
  }
}

final class NoWidgetStore implements WidgetStore {
  const NoWidgetStore();

  @override
  Future<bool> hasWidget() async => false;

  @override
  Future<void> write(String snapshot) async {}

  @override
  Future<void> clear() async {}
}
