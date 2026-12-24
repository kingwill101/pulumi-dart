import 'package:pulumi/pulumi.dart' as pulumi;

/// Status showing whether the server enabled infrastructure encryption.
enum InfrastructureEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static InfrastructureEncryption fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown InfrastructureEncryption value: $value'),
  };
}
