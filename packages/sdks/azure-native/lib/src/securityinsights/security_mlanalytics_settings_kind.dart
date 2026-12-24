import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of security ML Analytics Settings
enum SecurityMLAnalyticsSettingsKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAnomaly("Anomaly");

  static SecurityMLAnalyticsSettingsKind fromValue(String value) =>
      switch (value) {
        "Anomaly" => .valueAnomaly,
        _ => throw ArgumentError(
          'Unknown SecurityMLAnalyticsSettingsKind value: $value',
        ),
      };
}
