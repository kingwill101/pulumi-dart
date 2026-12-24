import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the ManagementServer resource.
enum ManagementServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceTypeUnspecified("INSTANCE_TYPE_UNSPECIFIED"),
  backupRestore("BACKUP_RESTORE");

  static ManagementServerType fromValue(String value) => switch (value) {
    "INSTANCE_TYPE_UNSPECIFIED" => .instanceTypeUnspecified,
    "BACKUP_RESTORE" => .backupRestore,
    _ => throw ArgumentError('Unknown ManagementServerType value: $value'),
  };
}
