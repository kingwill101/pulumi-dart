import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the setting
enum SettingKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAnomalies("Anomalies"),
  valueEyesOn("EyesOn"),
  valueEntityAnalytics("EntityAnalytics"),
  valueUeba("Ueba");

  static SettingKind fromValue(String value) => switch (value) {
    "Anomalies" => .valueAnomalies,
    "EyesOn" => .valueEyesOn,
    "EntityAnalytics" => .valueEntityAnalytics,
    "Ueba" => .valueUeba,
    _ => throw ArgumentError('Unknown SettingKind value: $value'),
  };
}
