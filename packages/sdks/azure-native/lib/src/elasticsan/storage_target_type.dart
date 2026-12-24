import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of storage target
enum StorageTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIscsi("Iscsi"),
  valueNone("None");

  static StorageTargetType fromValue(String value) => switch (value) {
    "Iscsi" => .valueIscsi,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown StorageTargetType value: $value'),
  };
}
