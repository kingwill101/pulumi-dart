import 'package:pulumi/pulumi.dart' as pulumi;

/// Property status
enum CFNFeatureConfigurationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static CFNFeatureConfigurationStatus fromValue(String value) =>
      switch (value) {
        "DISABLED" => .dISABLED,
        "ENABLED" => .eNABLED,
        _ => throw ArgumentError(
          'Unknown CFNFeatureConfigurationStatus value: $value',
        ),
      };
}
