import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls the connection region for client workers to cloud-hosted browsers. When enabled, workers connect to browsers in the closest Azure region for lower latency. When disabled, workers connect to browsers in the Azure region where the workspace was created.
enum EnablementStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EnablementStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown EnablementStatus value: $value'),
  };
}
