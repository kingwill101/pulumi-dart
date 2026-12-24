import 'package:pulumi/pulumi.dart' as pulumi;

/// The anomaly SecurityMLAnalyticsSettings status
enum SettingsStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProduction("Production"),
  valueFlighting("Flighting");

  static SettingsStatus fromValue(String value) => switch (value) {
    "Production" => .valueProduction,
    "Flighting" => .valueFlighting,
    _ => throw ArgumentError('Unknown SettingsStatus value: $value'),
  };
}
