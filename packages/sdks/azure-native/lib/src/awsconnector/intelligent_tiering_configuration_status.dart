import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the status of the configuration.
enum IntelligentTieringConfigurationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static IntelligentTieringConfigurationStatus fromValue(String value) =>
      switch (value) {
        "Disabled" => .disabled,
        "Enabled" => .enabled,
        _ => throw ArgumentError(
          'Unknown IntelligentTieringConfigurationStatus value: $value',
        ),
      };
}
