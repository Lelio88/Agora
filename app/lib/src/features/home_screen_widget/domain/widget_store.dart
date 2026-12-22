/// Là où la copie de l'agenda attend le widget d'écran d'accueil.
///
/// Invariant : seules des `AppException` en sortent ; [clear] ne laisse aucun
/// rdv sur l'appareil.
library;

abstract interface class WidgetStore {
  /// Vrai si au moins un widget Agora est posé sur l'écran d'accueil.
  Future<bool> hasWidget();

  /// Remplace la copie et redessine les widgets.
  Future<void> write(String snapshot);

  /// Efface la copie et redessine les widgets.
  Future<void> clear();
}
