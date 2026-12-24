import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the replication time is enabled.
enum ReplicationTimeStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static ReplicationTimeStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown ReplicationTimeStatus value: $value'),
  };
}
