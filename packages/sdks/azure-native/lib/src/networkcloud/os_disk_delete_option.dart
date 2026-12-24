import 'package:pulumi/pulumi.dart' as pulumi;

/// The strategy for deleting the OS disk.
enum OsDiskDeleteOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete");

  static OsDiskDeleteOption fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    _ => throw ArgumentError('Unknown OsDiskDeleteOption value: $value'),
  };
}
