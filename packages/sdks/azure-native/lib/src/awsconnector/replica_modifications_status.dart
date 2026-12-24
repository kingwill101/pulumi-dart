import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether Amazon S3 replicates modifications on replicas.  *Allowed values*: ``Enabled`` | ``Disabled``
enum ReplicaModificationsStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static ReplicaModificationsStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError(
      'Unknown ReplicaModificationsStatus value: $value',
    ),
  };
}
