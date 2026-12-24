import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode used to perform the migration: Online or Offline.
enum MigrationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  offline("Offline"),
  online("Online");

  static MigrationMode fromValue(String value) => switch (value) {
    "Offline" => .offline,
    "Online" => .online,
    _ => throw ArgumentError('Unknown MigrationMode value: $value'),
  };
}
