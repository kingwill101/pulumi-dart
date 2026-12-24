import 'package:pulumi/pulumi.dart' as pulumi;

/// The property to identify whether Backup Policy is enabled or not
enum ElasticBackupPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ElasticBackupPolicyState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ElasticBackupPolicyState value: $value'),
  };
}
