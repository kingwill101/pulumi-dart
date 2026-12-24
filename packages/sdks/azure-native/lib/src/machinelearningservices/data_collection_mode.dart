import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or disable data collection.
enum DataCollectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static DataCollectionMode fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown DataCollectionMode value: $value'),
  };
}
