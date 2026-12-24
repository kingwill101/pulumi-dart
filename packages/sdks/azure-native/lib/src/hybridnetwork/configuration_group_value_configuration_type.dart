import 'package:pulumi/pulumi.dart' as pulumi;

/// The value which indicates if configuration values are secrets
enum ConfigurationGroupValueConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSecret("Secret"),
  valueOpen("Open");

  static ConfigurationGroupValueConfigurationType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "Secret" => .valueSecret,
        "Open" => .valueOpen,
        _ => throw ArgumentError(
          'Unknown ConfigurationGroupValueConfigurationType value: $value',
        ),
      };
}
